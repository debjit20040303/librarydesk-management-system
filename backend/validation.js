function text(value, label, max) {
  if (typeof value !== 'string' || !value.trim() || value.trim().length > max) throw new Error(`${label} must contain 1–${max} characters.`);
  return value.trim();
}
function positive(value,label,max=2147483647) {
  if (!['number','string'].includes(typeof value) || String(value).trim()==='' || !Number.isInteger(Number(value)) || Number(value)<1 || Number(value)>max) throw new Error(`${label} must be a whole number from 1 to ${max}.`);
  return Number(value);
}
function book(b) {return [text(b.title,'Title',150),text(b.author,'Author',120),text(b.genre,'Genre',60),text(b.isbn,'ISBN / catalog code',20),positive(b.copies,'Copies',10000)];}
function member(b) {const email=text(b.email,'Email',150); if(!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) throw new Error('Enter a valid email.');return [text(b.name,'Name',100),email];}
function loan(b){return [positive(b.book_id,'Book'),positive(b.member_id,'Member'),positive(b.days,'Loan duration',60)];}
module.exports={positive,book,member,loan};
