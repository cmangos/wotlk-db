-- moved to spell_template
UPDATE spell_proc_event SET SpellFamilyMaskA0=0,SpellFamilyMaskA1=0,SpellFamilyMaskA2=0,SpellFamilyMaskB0=0,SpellFamilyMaskB1=0,SpellFamilyMaskB2=0,SpellFamilyMaskC0=0,SpellFamilyMaskC1=0,SpellFamilyMaskC2=0,procFlags=0 WHERE procFlags > 0 OR SpellFamilyMaskA0 > 0 OR SpellFamilyMaskA1 > 0 OR SpellFamilyMaskA2 > 0 OR SpellFamilyMaskB0 > 0 OR SpellFamilyMaskB1 > 0 OR SpellFamilyMaskB2 > 0 OR SpellFamilyMaskC0 > 0 OR SpellFamilyMaskC1 > 0 OR SpellFamilyMaskC2 > 0;

