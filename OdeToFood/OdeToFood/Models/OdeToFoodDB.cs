using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data.Entity;

namespace OdeToFood.Models
{                              //Drive from DBContext
    public class OdeToFoodDB : DbContext //Connection string name= OdeToFoodDB
    {
        public DbSet<Restaurant> Restaurants { get; set; }
        public DbSet<RestaurantReview> Reviews { get; set; }
    }
}