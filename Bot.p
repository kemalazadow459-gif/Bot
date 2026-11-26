import os
from telegram import Update
from telegram.ext import ApplicationBuilder, ContextTypes, CommandHandler

async def start(update: Update, context: ContextTypes.DEFAULT_TYPE):
    await context.bot.send_message(chat_id=update.effective_chat.id, text="Merhaba! Botunuz çalışıyor.")

if __name__ == '__main__':
    TOKEN = "9174199154:AAHjCrJs9gA38B2zTv60yEEgnB8qlaU_xRQ"
    application = ApplicationBuilder().token(TOKEN).build()
    
    start_handler = CommandHandler('start', start)
    application.add_handler(start_handler)
    
    application.run_polling()
