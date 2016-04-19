using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using TSMC.Repository;
using TSMC.Models;

namespace Repository.Test
{
    class Program
    {
        private static TSMCRepository _tsmcRepo = new TSMCRepository();
        private static RoleRepository _roleRepo = new RoleRepository();
        static void Main(string[] args)
        {

            var _roleclean = _roleRepo.DBMaintenance();
            Console.WriteLine(_roleclean.Message);

            OperationStatus _clean = _tsmcRepo.DBMaintenance();
            Console.WriteLine(_clean.Message);

        }
    }
}
