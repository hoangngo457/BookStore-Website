using System;
using System.Collections.Generic;
using System.Data;
using System.Data.Entity;
using System.Linq;
using System.Net;
using System.Web;
using System.Web.Mvc;
using BookStore_Web.Models;

namespace BookStore_Web
{
    public class UsersController : Controller
    {
       
        public ActionResult ListUser()
        {
            return View();
        }

        public ActionResult UserDetails(int userId)
        {
            
            return View(userId);
        }


        public ActionResult CreateUser()
        {
            return View();
        }

      
        public ActionResult EditUser(int userId)
        {
            return View(userId);
        }

    }
}
