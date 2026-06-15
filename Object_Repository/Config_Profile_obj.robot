*** Variables ***

${MENU_ITEMS}             //aside//div[@role='button']//p
${config profile management}    //span[normalize-space()='Config Profile Management']
${CONFIG_DROPDOWN} =           //div[contains(@class,'MuiCollapse-entered')]//div[@role='button']
${Authorization profile}        (//span[normalize-space()='Authorisation Profile'])[1]
