using System;
using System.Collections.Generic;
using System.Text;

namespace test2
{
    class Program
    {
        static void Main(string[] args)
        {
            // Creates and initializes a new Array with three elements of the same value.
            Array myArray = Array.CreateInstance(typeof(String), 12);
            myArray.SetValue("the", 0);
            myArray.SetValue("quick", 1);
            myArray.SetValue("brown", 2);
            myArray.SetValue("fox", 3);
            myArray.SetValue("jumps", 4);
            myArray.SetValue("over", 5);
            myArray.SetValue("the", 6);
            myArray.SetValue("lazy", 7);
            myArray.SetValue("dog", 8);
            myArray.SetValue("in", 9);
            myArray.SetValue("the", 10);
            myArray.SetValue("barn", 11);

            // Displays the values of the Array.
            Console.WriteLine("The Array contains the following values:");
            PrintIndexAndValues(myArray);

            // Searches for the first occurrence of the duplicated value.
            String myString = "theee";
            int myIndex = Array.IndexOf(myArray, myString);
            Console.WriteLine("The first occurrence of \"{0}\" is at index {1}.", myString, myIndex);

            // Searches for the first occurrence of the duplicated value in the last section of the Array.
            myIndex = Array.IndexOf(myArray, myString, 4);
            Console.WriteLine("The first occurrence of \"{0}\" between index 4 and the end is at index {1}.", myString, myIndex);

            // Searches for the first occurrence of the duplicated value in a section of the Array.
            myIndex = Array.IndexOf(myArray, myString, 6, 5);
            Console.WriteLine("The first occurrence of \"{0}\" between index 6 and index 10 is at index {1}.", myString, myIndex);
  
        }
        public static void PrintIndexAndValues(Array myArray)
        {
            for (int i = myArray.GetLowerBound(0); i <= myArray.GetUpperBound(0); i++)
                Console.WriteLine("\t[{0}]:\t{1}", i, myArray.GetValue(i));
        }


    }
}
