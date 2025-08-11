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
    public class OrdersController : Controller
    {
        private Book_StoreEntities db = new Book_StoreEntities();

        // GET: Orders
       

        public ActionResult OrderList()
        {
            return View();
        }

       
    }
}
