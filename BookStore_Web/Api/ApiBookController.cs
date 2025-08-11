using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Http;
using System.Web.Mvc;
using System.Net.Http;
using BookStore_Web.Models;

namespace BookStore_Web.Api
{
    [System.Web.Http.RoutePrefix("api/book")]
    public class ApiBookController : ApiController
    {
        Book_StoreEntities db = new Book_StoreEntities();

        [System.Web.Http.Route("getAllBook")]
        [System.Web.Http.HttpGet]
        public IHttpActionResult GetAllBook()
        {
            var books = db.Books.ToList();
            return Ok(books);
        }
    }
}