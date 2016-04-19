using System;
using System.Collections.Generic;
using System.Configuration;
using System.Diagnostics;
using System.Runtime.InteropServices;
using System.Text.RegularExpressions;
using System.Windows.Forms;

namespace MailingReport
{
    internal class Mail
        : Mailing, IMailing
    {
        private static class Program
        {
            [DllImport("kernel32.dll", SetLastError = true)]
            [return: MarshalAs(UnmanagedType.Bool)]
            private static extern bool AllocConsole();

            [DllImport("kernel32.dll", SetLastError = true)]
            [return: MarshalAs(UnmanagedType.Bool)]
            private static extern bool FreeConsole();

            [DllImport("kernel32", SetLastError = true)]
            private static extern bool AttachConsole(int dwProcessId);

            [DllImport("user32.dll")]
            private static extern IntPtr GetForegroundWindow();

            [DllImport("user32.dll", SetLastError = true)]
            private static extern uint GetWindowThreadProcessId(IntPtr hWnd, out int lpdwProcessId);

            /// <summary>
            /// The main entry point for the application.
            /// </summary>
            [STAThread]
            private static void Main(string[] args)
            {
                //TODO: better handling of command args, (handle help (--help /?) etc.)
                string mode = args.Length > 0 ? "console" : "gui"; //default to gui
                Debug.Write(mode);

                if (mode == "gui")
                {
                    Application.EnableVisualStyles();

                    Application.SetCompatibleTextRenderingDefault(false);

                    Application.Run(new MailReport());
                }
                else if (mode == "console")
                {
                    //Get a pointer to the forground window.  The idea here is that
                    //IF the user is starting our application from an existing console
                    //shell, that shell will be the uppermost window.  We'll get it
                    //and attach to it
                    IntPtr ptr = GetForegroundWindow();

                    int u;

                    GetWindowThreadProcessId(ptr, out u);

                    Process process = Process.GetProcessById(u);

                    // MessageBox.Show(process.ProcessName);

                    if (process.ProcessName == "cmd")    //Is the uppermost window a cmd process?
                    {
                        AttachConsole(process.Id);

                        //we have a console to attach to ..
                        //Console.WriteLine("hello. It looks like you started me from an existing console.");
                    }
                    else
                    {
                        //no console AND we're in console mode ... create a new console.

                        AllocConsole();

                        //Console.WriteLine("hello. It looks like you double clicked me to start AND you want console mode.  Here's a new console.");
                        //Console.WriteLine("press any key to continue ...");
                        //Console.ReadLine();
                    }

                    Mailing m = new Mailing();
                    List<string> consoleInputs = new List<string>(args);
                    if (consoleInputs.Contains("daily") || consoleInputs.Contains("weekly") || consoleInputs.Contains("monthly"))
                    {
                        var optStatus = m.SendReport(consoleInputs);
                        if (!optStatus.Status)
                        {
                            var errReportcmd = ConfigurationManager.AppSettings["errReportcmd"];
                            if (!String.IsNullOrEmpty(errReportcmd))
                            {
                                var errReportArgs = ConfigurationManager.AppSettings["errReportArgs"];
                                errReportArgs = Regex.Replace(errReportArgs, @"\[MESSAGE\]", optStatus.Message, RegexOptions.IgnoreCase);
                                ProcessStartInfo startInfo = new ProcessStartInfo();
                                startInfo.UseShellExecute = false;

                                //startInfo.RedirectStandardOutput = true;
                                startInfo.FileName = errReportcmd;
                                startInfo.Arguments = errReportArgs;
                                try
                                {
                                    Process.Start(startInfo);
                                }
                                catch (Exception ex)
                                {
                                    Console.WriteLine("Error Report Error.\n Message: {0}", ex.Message);
                                }
                            }
                        }
                    }
                    else
                    {
                        Console.WriteLine("\nPlease use");
                        Console.WriteLine(">" + System.AppDomain.CurrentDomain.FriendlyName + "  daily | weekly | monthly");

                        //Console.ReadLine();
                    }

                    FreeConsole();
                }
            }
        }
    }
}