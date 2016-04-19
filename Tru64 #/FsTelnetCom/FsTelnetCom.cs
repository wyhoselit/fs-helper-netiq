using System;
using System.Text;
using System.Runtime.InteropServices;
using Jscape.Telnet;

namespace FsTelnetCom
{
	/// <summary>
	/// Declaring a COM Interface
	/// </summary>
	# region Declaring a COM Interface

	/// <summary>
	/// A basic Telnet client that is capable of exchanging data non-interactively with the Telnet server.
	/// The client refuses all options both requested and offered by the TELNET server
	/// </summary>
	[Guid("3E594068-2AE8-4012-9518-CE814A61B4CD")]
	[InterfaceType(ComInterfaceType.InterfaceIsDual)]
	public interface IFsTelnetCom
	{
		string telnetsessionconnect();
		string sessionsend(string command);
		string sessionsendwait(string command, string prompt);
		
		string telnetconnect();
		string telnetsendwait(string prompt1, string command, string prompt2);
		void removeoutputstream(); // for telnetconnect() ONLY!
		void disconnect();
		
		
		string hostname
		{
			set;
			get;
		}

		int port
		{
			set;
			get;
		}

		int sessiontimeout
		{
			set;
			get;
		}

		int cmdtimeout
		{
			set;
			get;
		}

		string cmdterminator
		{
			set;
			get;
		}

		string username
		{
			set;
			get;
		}

		string password
		{
			set;
			get;
		}

		string loginprompt
		{
			set;
			get;
		}

		string passwordprompt
		{
			set;
			get;
		}

		string shellprompt
		{
			set;
			get;
		}


		bool connected // for telnetconnect() ONLY!
		{
			get;
		}

        string outputstream // for telnetconnect() ONLY!
		{
			get;
		}





	}

	#endregion


	[Guid("170BED47-A799-4e25-86F4-D71928C37D7A")]
	[ClassInterface(ClassInterfaceType.None)]
	[ProgId("Foreshow.FsTelnetCom")]
	public class FsTelnetCom: IFsTelnetCom, IDisposable
	{
		# region Properties
		/// <summary>
		/// The TELNET server host name or IP address
		/// </summary>
		private string strHostname = "";


		/// <summary>
		/// Option, TELNET server port number. Default is 23
		/// </summary>
		private int intport = -1;

		/// <summary>
		/// Option, The TelnetSession timeout in milliseconds for all running tasks to complete.
		/// Default timeout is 120000ms (120 seconds).
		/// </summary>
		private long lonSessiontimeout = 120000;

		/// <summary>
		/// Option, The maximum timeout for the command executing in milliseconds.
		/// The default timeout is 120 seconds. 
		/// </summary>
		private int intCmdtimeout = 30;


		/// <summary>
		/// Option, Command terminator used when sending data to TELNET server. Default: \r\n
		/// </summary>
		private string strCmdterminator = "\r\n";

        private string strShellprompt = "$";

		private string strUsername = "";
		private string strPassword = "";

		/// <summary>
		/// Option, The login prompt to wait for before sending username. Default is "login:".
		/// </summary>
		private string strLoginprompt = "login:";
		
		/// <summary>
		/// Option, The password prompt to wait for before sending password. Default is "Password:".
		/// </summary>
		private string strPasswordprompt = "Password:";

		/// <summary>
		/// Option, The shell prompt to wait for before sending commands. Default is "$".
		/// </summary>

		private Jscape.Telnet.TelnetSession session = null;

		// for telnetconnect() ONLY!

		private Jscape.Telnet.Telnet telnet = null;
		private StringBuilder sb = new StringBuilder();
		private bool bolconnected = false;

		// for telnetconnect() ONLY!

		# endregion

		
		/// <summary>
		/// Establishes connection with TELNET server and performs login using specified username and password.
		/// 
		/// </summary>
		/// <returns>Return error message if error occurred. Otherwise nothing</returns>
		public string telnetsessionconnect()
		{
		
			if (this.strHostname.Length>0 && this.strUsername.Length>0 && this.strPassword.Length>0)
			{
				try
				{
					if (intport > 0)
					{
						session = new TelnetSession(this.strHostname, intport);
					}
					else
					{
						session = new TelnetSession(this.strHostname); // use default port : 23
					}
                    
					session.CommandTerminator = this.strCmdterminator;
					session.LoginPrompt = this.strLoginprompt;
					session.PasswordPrompt = this.strPasswordprompt;
					session.ShellPrompt = this.strShellprompt;
					session.SessionTimeout = this.lonSessiontimeout;
					session.Connect(this.strUsername, this.strPassword);
					return ""; // if no error occurred
				}
				catch (System.Exception e)
				{
					return "Error: System error: " + e.Message;
				}

			}
			else
			{
				return "Error: Please provide hostname, username & password";
			}
		}


		/// <summary>
		/// Sends command to TELNET server terminated by command terminator.
		/// Remarks :
		/// Waits until the shell prompt is returned by TELNET server buffering response data
		/// as defined by the cmdtimeout property.
		/// </summary>
		/// <param name="command">The command to send</param>
		/// <returns>The response from the TELNET server.</returns>
		public string sessionsend(string command)
		{
			if (session != null)
			{
				try
				{
					if (command.Length > 0 && intCmdtimeout >0)
					{
						return session.Send(command, this.intCmdtimeout);
					}
					else
					{
						return "Error: Please provide the command to execute! and/or the cmdtimeout for the command must greater than zero!";
					}
				}
				catch (System.Exception e)
				{
					return "Error: System error: " + e.Message;
				}
			}
			else
			{
				return "Error: Please run telnetsessionconnect first!";
			}
		}

		/// <summary>
		/// Sends command to TELNET server terminated by command terminator.
		/// </summary>
		/// 
		/// Remarks
		/// 1) Waits until the prompt is returned by TELNET server buffering response data.
		/// 2) The SendWait method automatically appends '\n' to the command.
		/// 3) Use property: cmdtimeout as the maximum time to wait until prompt is returned by TELNET server. 
		/// 
		/// <param name="command">The command to send.</param>
		/// <param name="prompt">The prompt to wait for (returned by the TELNET server)</param>
		/// <returns>The response string from the TELNET server</returns>
		public string sessionsendwait(string command, string prompt)
		{
			if (session != null)
			{
				try
				{
					if (command.Length > 0 && prompt.Length > 0 && intCmdtimeout >0)
					{
						return session.SendWait(command, prompt, this.intCmdtimeout);
					}
					else
					{
						return "Error: Please provide the command to execute! as well as the prompt returned by the TELNET server, and/or the cmdtimeout for the command must greater than zero!";
					}
				}
				catch (System.Exception e)
				{
					return "Error: System error: " + e.Message;
				}
			}
			else
			{
				return "Error: Please run telnetsessionconnect first!";
			}

		}

		
		
		/// <summary>
		/// Establishes a telnet connection to the server
		/// 
		/// Remarks
		/// Upon successful connection, needs to check property: connected, and needs to read incoming data from the property: outputstream.
		/// </summary>
		/// <returns>Return error message if error occurred. Otherwise nothing</returns>
		public string telnetconnect()
		{
			if (this.strHostname.Length>0 && this.strUsername.Length>0 && this.strPassword.Length>0)
			{

					try
					{
						if (intport > 0)
						{
							telnet = new Telnet(this.strHostname, intport);
						}
						else
						{
							telnet = new Telnet(this.strHostname); // use default port : 23
						}
						telnet.ConnectedEvent += new Telnet.ConnectedEventHandler(OnConnected);
						telnet.DisconnectedEvent += new Telnet.DisconnectedEventHandler(OnDisconnected);
						telnet.DoOptionEvent += new Telnet.DoOptionEventHandler(OnDoOption);
						telnet.DontOptionEvent += new Telnet.DontOptionEventHandler(OnDontOption);
						telnet.WillOptionEvent += new Telnet.WillOptionEventHandler(OnWillOption);
						telnet.WontOptionEvent += new Telnet.WontOptionEventHandler(OnWontOption);
						telnet.DataReceivedEvent += new Telnet.DataReceivedEventHandler(OnDataReceived);

						// Create new Auto login script ...
						TelnetScript script = new TelnetScript(telnet);
						// Create auto login tasks ...
						TelnetTask usernameTask = new TelnetTask(this.strLoginprompt, this.strUsername, this.strPasswordprompt);
						TelnetTask passwordTask = new TelnetTask(this.strPasswordprompt, this.strPassword, this.strShellprompt);
						// Add auto login tasks to script.
						script.AddTask(usernameTask);
						script.AddTask(passwordTask);
						
						telnet.Connect();
						return ""; // if no error occurred
					}
					catch (System.Exception e)
					{
						return "Error: System error: " + e.Message;
					}

			}
			else
			{
				return "Error: Please provide hostname, username & password";
			}

		}

		/// <summary>
		/// execute command base on prompt1 & prompt2
		/// </summary>
		/// <param name="prompt1">The shell prompt this task should wait for before executing the command</param>
		/// <param name="command">The command to execute</param>
		/// <param name="prompt2">The end shell prompt this task should wait for to indicate that this task is finished.</param>
		/// <returns>string "1" : command is complete, return error message if error occurred</returns>
		public string telnetsendwait(string prompt1, string command, string prompt2)
		{
			try
			{
				if (this.bolconnected && telnet != null)
				{
					string strReturn = "";
					TelnetScript cmdscript = new TelnetScript(telnet);
					TelnetTask cmdTask =  new TelnetTask(prompt1, command, prompt2);
					cmdscript.AddTask(cmdTask);
					cmdscript.Tail.Timeout = System.Convert.ToUInt16(this.intCmdtimeout);
					cmdscript.Tail.Execute();
					while (cmdscript.Tail.IsComplete())
					{
						strReturn = "1";
					}
					return strReturn;
				}
				else
				{
					return "Error: Please run telnetconnect first!";
				}
			}
			catch (System.Exception e)
			{
				return "Error: System error: " + e.Message;
			}
		}

	

		/// <summary>
		/// empty all outputstream  
		/// </summary>
		public void removeoutputstream()
		{
			sb.Remove(0, sb.Length);
		}

		/// <summary>
		/// Disconnects from TELNET server.
		/// </summary>
		public void disconnect()
		{
			if (session != null)
				session.Disconnect();

			if (telnet != null)
				telnet.Disconnect();

		}
	

		# region Events for telnetconnect() ONLY!

		private void OnConnected(object sender, TelnetConnectedEventArgs e) 
		{			
			this.bolconnected = true;
		}
		
		private void OnDisconnected(object sender, TelnetDisconnectedEventArgs e) 
		{
			this.bolconnected = false;
		}

		public void OnDoOption(object sender, TelnetDoOptionEventArgs e) 
		{
			telnet.SendWontOption(e.Option);
		}
		public void OnDontOption(object sender, TelnetDontOptionEventArgs e) 
		{
			telnet.SendDontOption(e.Option);
		}
		public void OnWillOption(object sender, TelnetWillOptionEventArgs e) 
		{
			telnet.SendDontOption(e.Option);
		}
		public void OnWontOption(object sender, TelnetWontOptionEventArgs e) 
		{
			telnet.SendWontOption(e.Option);
		}
		public void OnDataReceived(object sender, TelnetDataReceivedEventArgs e) 
		{
			AppendText(telnet.Encoding.GetString(e.Data));
		}


		# endregion

		/// <summary>
		/// for telnetconnect() ONLY!
		/// </summary>
		/// <param name="text"></param>
		private void AppendText(string text)
		{
			text = text.Replace("\r", "\n");
			text = text.Replace("\n\n", "\r\n");

			text = text.Replace("\t", "    ");
			sb.Append(text);
		}
		
		
		#region IDisposable 成員

		public void Dispose()
		{
			// TODO:  加入 FsTelnetCom.Dispose 實作
			GC.SuppressFinalize(this);
		}


		#endregion

		# region Properties

		public string hostname
		{
			get { return this.strHostname; }
			set { this.strHostname = value; }
		}

		public int port
		{
			get { return this.intport; }
			set{ this.intport = value; }
		}

		public int sessiontimeout
		{
			get { return System.Convert.ToInt16(this.lonSessiontimeout); }
			set{ this.lonSessiontimeout = System.Convert.ToUInt16(value); }
		}

		public int cmdtimeout
		{
			get { return this.intCmdtimeout; }
			set{ this.intCmdtimeout = value; }
		}

		public string cmdterminator
		{
			get { return this.strCmdterminator; }
			set{ this.strCmdterminator = value; }
		}

		public string username
		{
			get { return this.strUsername; }
			set{ this.strUsername = value;}
		}

		public string password
		{
			get { return this.strPassword; }
			set{ this.strPassword = value;}
		}

		public string loginprompt
		{
			get { return this.strLoginprompt; }
			set{ this.strLoginprompt = value;}
		}

		public string passwordprompt
		{
			get { return this.strPasswordprompt; }
			set{ this.strPasswordprompt = value;}
		}

		public string shellprompt
		{
			get { return this.strShellprompt; }
			set{ this.strShellprompt = value;}
		}

		public bool connected // for telnetconnect() ONLY!
		{
			get { return this.bolconnected; }
		}

		public string outputstream // for telnetconnect() ONLY!
		{
			get
			{
				if (this.sb.Length > 0)
				{
					return this.sb.ToString();
				}
				else
				{
					return "The Telnet Server returns nothing now!"; 
				}
			}
		}

		#endregion


	}
}
