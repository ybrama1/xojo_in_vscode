#tag Module
Protected Module TaskCommands
	#tag Method, Flags = &h0
		Sub AddTask(ByRef tasks() As App.Task)
		  Print("Enter task titleooooooo:")
		  Var title As String = Input.Trim
		  
		  Print("Enter due date (YYYY-MM-DD) or leave blank:")
		  Var dueDate As String = Input.Trim
		  
		  Var priority As Integer = 0
		  Var validPriority As Boolean = False
		  Do Until validPriority
		    Print("Enter priority (integer, e.g., 0 = lowest):")
		    Var pStr As String = Input.Trim
		    If pStr = "" Then
		      priority = 0
		      validPriority = True
		    Else
		      Try
		        priority = Val(pStr)
		        validPriority = True
		      Catch
		        Print("Invalid priority, try again.")
		      End Try
		    End If
		  Loop
		  
		  Var t As App.Task
		  t.Title = title
		  t.DueDate = dueDate
		  t.Priority = priority
		  t.Done = False
		  tasks.Add t
		  
		  If Not App.SaveTasks(tasks) Then
		    Print("Error saving tasks.")
		  Else
		    Print("Task added.")
		  End If
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub DeleteTask(ByRef tasks() As App.Task)
		  If tasks.Count <= 0 Then
		    Print("No tasks available to delete.")
		    Return
		  End If
		  
		  Print("Enter task number to delete:")
		  Var inputStr As String = Input.Trim
		  Var n As Integer = Val(inputStr)
		  
		  If n >= 0 And n <= tasks.Count - 1 Then
		    tasks.RemoveAt(n)
		    If Not App.SaveTasks(tasks) Then
		      Print("Error saving tasks.")
		    Else
		      Print("Task #" + Str(n) + " deleted.")
		    End If
		  Else
		    Print("Invalid task number.")
		  End If
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub ListTasks(tasks() As App.Task)
		  If tasks.Count <= 0 Then
		    Print("No tasks found. Maybe you should start adding some? aaaaa")
		  Else
		    For i As Integer = 0 To tasks.Count - 1
		      Var status As String = If(tasks(i).Done, "x", " ")
		      Var due As String = If(tasks(i).DueDate <> "", tasks(i).DueDate, "No due date")
		      Var priorityStr As String = Str(tasks(i).Priority)
		      Print(Str(i) + ": [" + status + "] " + tasks(i).Title + _
		      " | Due: " + due + " | Priority: " + priorityStr)
		    Next
		  End If
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub MarkTask(ByRef tasks() As App.Task)
		  If tasks.Count <= 0 Then
		    Print("No tasks available to mark.")
		    Return
		  End If
		  
		  Print("Enter task number to mark as done:")
		  Var inputStr As String = Input.Trim
		  Var n As Integer = Val(inputStr)
		  
		  If n >= 0 And n <= tasks.Count - 1 Then
		    tasks(n).Done = True
		    If Not App.SaveTasks(tasks) Then
		      Print("Error saving tasks.")
		    Else
		      Print("Task #" + Str(n) + " marked as done.")
		    End If
		  Else
		    Print("Invalid task number.")
		  End If
		End Sub
	#tag EndMethod


	#tag ViewBehavior
		#tag ViewProperty
			Name="Name"
			Visible=true
			Group="ID"
			InitialValue=""
			Type="String"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="Index"
			Visible=true
			Group="ID"
			InitialValue="-2147483648"
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="Super"
			Visible=true
			Group="ID"
			InitialValue=""
			Type="String"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="Left"
			Visible=true
			Group="Position"
			InitialValue="0"
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="Top"
			Visible=true
			Group="Position"
			InitialValue="0"
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
	#tag EndViewBehavior
End Module
#tag EndModule
