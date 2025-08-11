using System.Data;
using System.Data.Entity;
using System.Linq;
using System.Net;
using System.Web.Mvc;
using BookStore_Web.Models;

namespace BookStore_Web
{
    public class BooksController : Controller
    {
        public ActionResult BookList()
        {
            return View();
        }

        public ActionResult BookDetails(int bookId)
        {

            return View(bookId);
        }

        public ActionResult CreateBook()
        {
            return View();
        }


        public ActionResult EditBook(int bookId)
        {

            return View(bookId);
        }
    }
}
