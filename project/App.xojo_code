#tag Class
Protected Class App
Inherits ConsoleApplication
	#tag Event
		Function Run(args() as String) As Integer
		  Var tasks_list() As Task = LoadTasks()
		  
		  // Check for command line arguments
		  // To test, go to Build Settings - Shared and add in the Command Line Arguments field, under Debug:
		  // add "Buy groceries" "2025-08-15" 1
		  If Args.Count >= 2 Then
		    Var cmd As String = args(1).Lowercase.Trim
		    
		    Select Case cmd
		    Case "add"
		      If Args.Count = 5 Then
		        // Expected: add "title" "dueDate" priority
		        Var title As String = args(2).Trim
		        Var dueDate As String = args(3).Trim
		        Var priority As Integer = Val(args(4))
		        
		        Var t As Task
		        t.Title = title
		        t.DueDate = dueDate
		        t.Priority = priority
		        t.Done = False
		        
		        tasks_list.Add t
		        If SaveTasks(tasks_list) Then
		          Print("Task added via command line.")
		        Else
		          Print("Failed to save task.")
		        End If
		        Return 0 // Exit after command line operation
		      Else
		        Print("Usage: add <title> <dueDate> <priority>")
		        Return -1 // Error exit code
		      End If
		      
		    Case Else
		      Print("Unknown command line argument: " + cmd)
		      Return 1
		    End Select
		  End If
		  
		  // No command line args: interactive mode
		  
		  Print(WelcomeBanner)
		  TaskCommands.ListTasks(tasks_list)
		  
		  Var command As String
		  
		  Do
		    command = Input
		    
		    Select Case command.Lowercase.Trim
		    Case "add"
		      TaskCommands.AddTask(tasks_list)
		      
		    Case "list"
		      TaskCommands.ListTasks(tasks_list)
		      
		    Case "mark"
		      TaskCommands.MarkTask(tasks_list)
		      
		    Case "delete"
		      TaskCommands.DeleteTask(tasks_list)
		      
		    Case "exit"
		      Exit Do
		      
		    Else
		      Print("Unknown command. Use: add, list, mark, delete or exit")
		    End Select
		  Loop
		  
		  Return 0
		End Function
	#tag EndEvent


	#tag Method, Flags = &h0
		Function LoadTasks() As Task()
		  Var tasks() As Task
		  
		  Var baseFolder As FolderItem = SpecialFolder.ApplicationData.Child("console-tasks")
		  If Not baseFolder.Exists Then
		    Return tasks // empty array, no folder no tasks
		  End If
		  
		  Try
		    Var f As FolderItem = baseFolder.Child("tasks.json")
		    If Not f.Exists Then
		      Return tasks // Empty array if no file
		    End If
		    
		    Var Input As TextInputStream = TextInputStream.Open(f)
		    Var jsonString As String = Input.ReadAll
		    Input.Close
		    
		    Var json As New JSONItem(jsonString)
		    
		    For i As Integer = 0 To json.Count - 1
		      Var taskJson As JSONItem = json.ValueAt(i)
		      Var t As Task
		      t.Title = taskJson.Value("Title").StringValue
		      t.Done = taskJson.Value("Done").BooleanValue
		      t.DueDate = taskJson.Value("DueDate").StringValue
		      t.Priority = taskJson.Value("Priority").IntegerValue
		      tasks.Add(t)
		    Next
		    
		  Catch e As IOException
		    // File read or parse error, return empty array
		    Return tasks
		  End Try
		  
		  Return tasks
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function SaveTasks(tasks() As Task) As Boolean
		  Var baseFolder As FolderItem = SpecialFolder.ApplicationData.Child("console-tasks")
		  If Not baseFolder.Exists Then
		    Try
		      baseFolder.CreateFolder
		    Catch ex As IOException
		      Return False
		    End Try
		  End If
		  
		  Try
		    Var json As New JSONItem
		    
		    For Each t As Task In tasks
		      Var taskJson As New JSONItem
		      taskJson.Value("Title") = t.Title
		      taskJson.Value("Done") = t.Done
		      taskJson.Value("DueDate") = t.DueDate
		      taskJson.Value("Priority") = t.Priority
		      json.Add(taskJson) // Append task JSON object to array
		    Next
		    
		    Var f As FolderItem = baseFolder.Child("tasks.json")
		    
		    // Create or overwrite file
		    Var output As TextOutputStream = TextOutputStream.Create(f)
		    output.Write(json.ToString) // Write JSON string
		    output.Close
		    
		    Return True
		    
		  Catch e As IOException
		    // Handle or log error appropriately
		    Return False
		  End Try
		End Function
	#tag EndMethod


	#tag Constant, Name = WelcomeBanner, Type = String, Dynamic = False, Default = \"********************************************\r\n*                                          *\r\n*      Welcome to Task List Manager        *\r\n*                                          *\r\n********************************************\r\n\r\nType commands like add\x2C list\x2C mark\x2C delete\x2C exit\r\n\r\n", Scope = Public
	#tag EndConstant


	#tag Structure, Name = Task, Flags = &h0
		Title As String * 250
		  Done As Boolean
		  DueDate As String * 50
		Priority As Integer
	#tag EndStructure


	#tag ViewBehavior
	#tag EndViewBehavior
End Class
#tag EndClass
