/* Indirect addressing to access variable names
   Source: utl-indirect-addressing-to-access-variable-names.sas
   Uses VNAME() with array indexing to concatenate student names
   for subjects where they have a non-missing indicator (1). */

data have;
   input Subject$ roger mary mike mark;
cards4;
Math        1      1    1    1
History     1      1    .    .
Music       .      .    .    1
;;;;
run;

data want;
  set have;
  length class_list $30;
  array avars{4} ROGER MARY MIKE MARK;
  do i=1 to dim(avars);
    if avars{i} ne . then class_list=catx(",",class_list,vname(avars{i}));
  end;
  total=sum(of avars{*});
  drop i;
run;

proc print data=want;
run;
