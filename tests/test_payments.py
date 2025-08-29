import sys
import types
import importlib.machinery
from pathlib import Path


class Dummy:
    """Simple stub class accepting any arguments."""
    def __init__(self, *args, **kwargs):
        pass


class DummyDispatcher(Dummy):
    def message_handler(self, *args, **kwargs):
        def decorator(func):
            return func
        return decorator

    def callback_query_handler(self, *args, **kwargs):
        def decorator(func):
            return func
        return decorator


def stub_module(name, **attrs):
    module = types.ModuleType(name)
    for k, v in attrs.items():
        setattr(module, k, v)
    sys.modules[name] = module
    return module

# Stub aiogram hierarchy
stub_module('aiogram', Bot=Dummy, Dispatcher=DummyDispatcher,
            types=types.SimpleNamespace(Message=Dummy,
                                       InlineKeyboardMarkup=Dummy,
                                       InlineKeyboardButton=Dummy,
                                       CallbackQuery=Dummy))
stub_module('aiogram.utils')
stub_module('aiogram.utils.executor')
stub_module('aiogram.contrib')
stub_module('aiogram.contrib.fsm_storage')
stub_module('aiogram.contrib.fsm_storage.memory', MemoryStorage=Dummy)
stub_module('aiogram.dispatcher', FSMContext=Dummy)
stub_module('aiogram.dispatcher.filters')
class State: pass
class StatesGroup: pass
stub_module('aiogram.dispatcher.filters.state', State=State, StatesGroup=StatesGroup)

# Stub telethon modules
stub_module('telethon', TelegramClient=Dummy, events=types.SimpleNamespace())
stub_module('telethon.errors', SessionPasswordNeededError=Exception,
           PhoneNumberInvalidError=Exception,
           PhoneCodeInvalidError=Exception,
           PhoneCodeExpiredError=Exception,
           FloodWaitError=Exception)

# Stub yookassa
class Payment:
    @staticmethod
    def create(*args, **kwargs):
        return types.SimpleNamespace(id='id', confirmation=types.SimpleNamespace(confirmation_url='url'))

    @staticmethod
    def find_one(payment_id):
        return types.SimpleNamespace(status='succeeded')

class Configuration:
    account_id = None
    secret_key = None

stub_module('yookassa', Payment=Payment, Configuration=Configuration)

# Stub pymorphy3 and snowballstemmer
class MorphAnalyzer:
    def parse(self, word):
        return [types.SimpleNamespace(normal_form=word)]

stub_module('pymorphy3', MorphAnalyzer=MorphAnalyzer)

class DummyStemmer:
    def stemWord(self, word):
        return word

stub_module('snowballstemmer', stemmer=lambda lang: DummyStemmer())

# Ensure required JSON exists
Path('texts.json').write_text('{}')

# Load main module
main = importlib.machinery.SourceFileLoader('main', 'main.py').load_module()


def test_create_pro_payment_amount_format(monkeypatch):
    captured = {}

    def fake_create_payment(user_id, amount, description):
        captured['user_id'] = user_id
        captured['amount'] = amount
        captured['description'] = description
        return 'id', 'url'

    monkeypatch.setattr(main, 'create_payment', fake_create_payment)
    payment_id, url = main.create_pro_payment(42)
    assert (payment_id, url) == ('id', 'url')
    assert captured['amount'] == f"{main.PRO_MONTHLY_RUB:.2f}"
    assert captured['user_id'] == 42
    assert 'Подписка PRO' in captured['description']
