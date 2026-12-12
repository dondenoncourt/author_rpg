**free

ctl-opt dftactgrp(*no) actgrp(*caller);

exec sql include SQLCA;

dcl-s articleId int(20);
dcl-s articleTitle varchar(255);
dcl-s displayLine char(52);
dcl-s foundRows ind inz(*off);

exec sql
  declare publishedCursor cursor for
    select id, coalesce(title, '')
      from denoncour1.published
      order by id;

exec sql open publishedCursor;
if SQLSTATE <> '00000';
  dsply ('OPEN failed. SQLSTATE=' + SQLSTATE);
  *inlr = *on;
  return;
endif;

dow *on;
  exec sql
    fetch publishedCursor into :articleId, :articleTitle;

  if SQLSTATE = '02000';
    leave;
  elseif SQLSTATE <> '00000';
    dsply ('FETCH failed. SQLSTATE=' + SQLSTATE);
    leave;
  endif;

  foundRows = *on;
  displayLine = %char(articleId) + ': ' + %trim(articleTitle);
  dsply %trim(displayLine);
enddo;

exec sql close publishedCursor;
if SQLSTATE <> '00000';
  dsply ('CLOSE failed. SQLSTATE=' + SQLSTATE);
endif;

if not foundRows;
  dsply 'No rows found.';
endif;

*inlr = *on;
return;
