const {test}=require('node:test');const assert=require('node:assert/strict');const v=require('./validation');
test('book trims text and converts copies',()=>assert.deepEqual(v.book({title:' A ',author:'B',genre:'C',isbn:'X',copies:'2'}),['A','B','C','X',2]));
test('rejects zero or fractional copies',()=>{for(const copies of [0,1.2]) assert.throws(()=>v.book({title:'A',author:'B',genre:'C',isbn:'X',copies}));});
test('rejects blank titles',()=>assert.throws(()=>v.book({title:' ',author:'B',genre:'C',isbn:'X',copies:2})));
test('validates email',()=>{assert.throws(()=>v.member({name:'A',email:'bad'}));assert.deepEqual(v.member({name:' A ',email:'a@example.com'}),['A','a@example.com']);});
test('validates loan duration',()=>{assert.deepEqual(v.loan({book_id:1,member_id:'2',days:14}),[1,2,14]);assert.throws(()=>v.loan({book_id:1,member_id:2,days:61}));});
test('rejects invalid IDs',()=>{for(const val of [null,true,[],0,'']) assert.throws(()=>v.positive(val,'ID'));});
