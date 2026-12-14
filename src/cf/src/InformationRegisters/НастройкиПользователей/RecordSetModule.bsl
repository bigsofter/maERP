#Область ОбработчикиСобытий

// Права группы «Настройки доступа» («Кассир», «Видеть суммы (производство)» и другие) меняет только администратор
// (SEC-2, решение владельца 2026-10-05). Бытовые настройки - принтеры, касса, склад - пользователь пишет себе сам.
// ОбменДанными.Загрузка проверку не снимает: планов обмена с регистром нет, а выставить признак может любой код.
//
// Параметры:
//  Отказ     - Булево - отказ от записи.
//  Замещение - Булево - режим записи набора.
//
// BSLLS:DataExchangeLoading-off - признак загрузки выставляет любой код, проверка прав от него не зависит
Процедура ПередЗаписью(Отказ, Замещение)

	Менеджер = РегистрыСведений.НастройкиПользователей;
	Если Не Менеджер.ЭтоАдминистраторНастроек() И Менеджер.ИзменяютсяПраваДоступа(ЭтотОбъект, Замещение) Тогда
		Отказ = Истина;
		ОбщегоНазначенияКлиентСервер.СообщитьПользователю(НСтр(
			"ru = 'Права пользователей (группа «Настройки доступа») меняет только администратор.';
			|fr = 'Seul l''administrateur modifie les droits des utilisateurs (groupe « Paramètres d''accès »).';
			|en = 'Only the administrator can change user rights (the ""Access settings"" group).';
			|es = 'Solo el administrador puede cambiar los derechos de los usuarios (grupo «Configuración de acceso»).'"));
	КонецЕсли;
	Если Не Отказ И Не Менеджер.ЭтоАдминистраторНастроек() И Менеджер.ИзменяетсяСкладОграниченногоПользователя(ЭтотОбъект, Замещение) Тогда
		Отказ = Истина;
		ОбщегоНазначенияКлиентСервер.СообщитьПользователю(НСтр(
			"ru = 'Склад пользователя, работающего только со своим складом или с потребностями своей точки, меняет только администратор.';
			|fr = 'Seul l''administrateur modifie l''entrepôt d''un utilisateur limité à son entrepôt ou aux besoins de son point de vente.';
			|en = 'Only the administrator can change the warehouse of a user limited to their own warehouse or to the needs of their store.';
			|es = 'Solo el administrador puede cambiar el almacén de un usuario limitado a su almacén o a las necesidades de su punto de venta.'"));
	КонецЕсли;

КонецПроцедуры
// BSLLS:DataExchangeLoading-on

#КонецОбласти
