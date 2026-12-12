Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92CDB606A31D
	for <amd-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 21:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Twa88zF1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C55E310F0CC;
	Sat, 12 Dec 2026 21:06:47 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013062.outbound.protection.outlook.com
 [40.93.201.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7200510F0C7
 for <amd-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 21:06:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tfffzKZW94OgAMbMeNkwQ9TWMc2X3lwieipaA+QtpgyNvsYMzdtMgu7Jjs3qMQknAuPSSbFYTOUPglAyA9rxN1aQ7sldgfQUK7hjkny4NnQ++9xGx0sDnYkOsZDLahk44RFlzi1WI/La0ibuMKMl/267XV5UUjfoOO6ZVw8/HNkNxzZvZm8dx03+G5pDG1zjXKhuKwvYqiTpO245q1/zfQ3wai8mSTHg12Hjk3yKX5JDh3niuiK3cJSF/TAvxdxmDcAToU9DiQq5S8p+540KUQUtPHo2IDQ2RcsNLS/5bIelSrGcEC8K53TSDteGYwZI0uEVReBd8/MmMuR7d126Zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IOhD7T1BowR/GzoBqC6hqh3DHRxb7eEHixIrIksKoeo=;
 b=QL1yD83nJqkAItfDxMjPXoU47SNTyEbxG/ZbI4EU3B7WmKklabNqOiqFkHF2Ic37hfmN0ssn8/i2WKJt18AfCVPMqozGfnYq9o9t2R/qS/oBgPDfglETgaBL9F+u/Y/eVus/L9IhphhNwqvY0YI9xODuEt3V87dBeOuM+DM0eM+Nbu7fVi34ZKx2aTF3ndjkjnTjBF8+Ym66dEBGxuoZ5qPH6WXAqWl6x44XhFEPfHrobRvUdLJpt9koILp3GHjO8zDJUC1++WnrJKYnMQH7ljRICctxHoAxILxaeVZPuECU7BLVY9s4//6BOxm0MJw1DB6DIBRZgl9uhAuELHTr7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IOhD7T1BowR/GzoBqC6hqh3DHRxb7eEHixIrIksKoeo=;
 b=Twa88zF1QG3swDKfWIiCVZQ4DnWtfA8hI1luK6W5FwQLQ7Ixth5BBW90KCiMa0QTpPeIAPK3ReQMoYk95Wb6gwBS1vlZavpfe7JRqf4A30QMeDnfDxeA+kgnBFPkuluGJx2REFdILFkoFTgCK3ZRYSicxR5SFviG+R1ga7dyZzw=
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by SJ1PR12MB6099.namprd12.prod.outlook.com
 (2603:10b6:a03:45e::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sat, 12 Dec
 2026 21:06:30 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Sat, 12 Dec 2026
 21:06:30 +0000
From: "Vallem, Praneeth" <Praneeth.Vallem@amd.com>
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Kuehling, Felix" <Felix.Kuehling@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Koenig, Christian" <Christian.Koenig@amd.com>,
 "Yang, Philip" <Philip.Yang@amd.com>, "Averineni, Sai Ankith"
 <SaiAnkith.Averineni@amd.com>
Subject: [PATCH v2 3/7] drm/amdkfd: reject USERPTR with DOORBELL or MMIO_REMAP
 on alloc
Thread-Topic: [PATCH v2 3/7] drm/amdkfd: reject USERPTR with DOORBELL or
 MMIO_REMAP on alloc
Thread-Index: AQHdinyn8Lgc9NRmcEWbCnkuh1nMnA==
Date: Sat, 12 Dec 2026 21:06:28 +0000
Message-ID: <4707867aae8d9ab4b30431c6a171d20f6292daf1.1797109217.git.praneeth.vallem@amd.com>
References: <cover.1797109217.git.praneeth.vallem@amd.com>
In-Reply-To: <cover.1797109217.git.praneeth.vallem@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV2PR12MB903269:EE_|SJ1PR12MB6099:EE_
x-ms-office365-filtering-correlation-id: f727ed32-f564-43ff-69a1-08df5893cb0c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|38070700021|10067099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261102123227099003|261021123027099003|261021121427099003|261021135927099003|261022075727099003|261009221227099003|261009223027099003|261022105027099003|11063799006;
x-microsoft-antispam-message-info: 1OCUUcOkr3k42FmLnRAkRFbyjPZY+xC48+QELaahcJURaaGzG1uI9tL+Nx5IVhNM8D/qRaYAnqg61ZvgFMElm4PhhmTUdkOYOOcqBUVhn38gJP7vrIYfJNEs3KoHRFmgW3swOLLTEVBggrmA1aSIlyoGKWfnQIQPqHHrlrL6G4nHS3aVqPYPK9ygUmlQxyNFqFMcvwye5qaO4WnVzEbXVxjG0o6QgtAIhpjVMVgRYZoRauVqCUv83ixmgS24bVsdtSUwvl6YzUbXuCvIj9zoxpjR4O+UPsL7k189tEsB8t9HBZsaavDz32GIF2mg2YsbgmS/dcti65kA+0ffcrIPWEYymHunPdaUoxpiqvVW7doSrQ7P8lpL+HvVIbau8FSYEgIbQ/P0etwVUw7FSJqvutjkUHT/9sfnQwcHhlbT/N5l0drYGpwW91vkzdoSwrVGfnCssHkVl85wChnt/EbiipfxY4K3Sexya/9ddlgB+5RORyMqbhT3I29JR+9n/Dlb1q2+jZBpseh9ErkJYPFv4NfrQp6b0vwkaml0fH8qP5as+XKHS4rESBY4rZQTtYdyvZk3HGHvAmqDN1Sp9RZxEKt0pHUE08YNMVwyaV+Qv0/oOGMtFV0Y624ECbEzCydslMdFiBh30BJOYHNfCYIwT0ojY/MesGPi3rmEqUyjQEBCDrIHCeNN0GuNZryIbQ4A22tWRqVLtuxJke8bhVnntCegg8z9TNkdguw4gqKPEaI=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(261021123027099003)(261021121427099003)(261021135927099003)(261022075727099003)(261009221227099003)(261009223027099003)(261022105027099003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?OFZFM0h4TnRiVDk5Ky93MXd5VEQ2Ukc2SS9ISVZrbFlVL0tqeEdmS0ovakh0?=
 =?utf-8?B?aTlYYkFDcXl5MnR0eTVqR3c2TVBzQU9RQmxldjVPM0FSOFozOGxTZXZIdThq?=
 =?utf-8?B?WnJkckRjWVc3cVhrUDc0SCtuOFpXdkwzaHlXTVZvYnNpUDhIU1RSNUl2NTM2?=
 =?utf-8?B?RUVkekpGQWJ0VFFQZ3VkV1RpNkt3R0IzYVpUbjcwSmpzaVMzWGcyQmFyYWdP?=
 =?utf-8?B?QXI3TVN1TVZjZFF4VUlmTkpCcElNYVFXNDZkSFBaLzNZTVNET01saDlueVJt?=
 =?utf-8?B?dDUwTGZhdWsxR0lQMW5jS2lwRStKTEx0RzFzRlc3dnhTSndtWGpPejV5Z1cr?=
 =?utf-8?B?aENEekdGb2lMWUVmeHRsZVc1Zm0yQ3Q1NnVCRHpESDFLWngvcXR6L25zbjFt?=
 =?utf-8?B?bFJjWVQ0Z3hjdEdDemtmNUIrNWxkNmFaUzBDNmQraURlVGMzTC9wU09ZSXJ3?=
 =?utf-8?B?VFY5RGZ3Y0FWb1pEa0JqVE8weTNwSmRQSlFoUG43dmRSa0dueU1NRFhUV0Np?=
 =?utf-8?B?TGZxWHNNRjN4ZXZWZ0lwcDNSNU8rMG5KajUzR0lFb0FGdy9uNnBkWXRjc0Mz?=
 =?utf-8?B?dkhQcXlIZE9peWF6VkJ2QzhnMEF1d1Z5U2tveEw1a1dkOGY1R3NxREFhUHpK?=
 =?utf-8?B?OWpvbTNqWlVmUHQ0NUR4T1ZmZ0JTSmxDenRoZkdhRW1SMDZpUDhUNzR3N0dj?=
 =?utf-8?B?SkZyOVRXNDZKTTR3YithKzI5ZE9iWUFnMWowVWNOYkFjNnMvSzhZM1pGcVNN?=
 =?utf-8?B?and0UmI4bEhkTUNQejV2Mm1RSEwxK0xXWStNQmYvQXNsc2VOZDM5VHpNbXhD?=
 =?utf-8?B?ZGw2U1VtVUYrVkhyMlpxYmtCaE1aUFFKcnBOai9IaHI0eG5jUlo1aUkzYzI5?=
 =?utf-8?B?VDBXcTZVUmQvRGRDMFBJWGx5a0lJNTNxRTM1OG9tQ0M5OVVMUTRmVHVjenox?=
 =?utf-8?B?OEYxYW53WExjUU8zMUdHYnNienZaUHgxaldZZndaYUU0MHhSK083ZHk0SWtC?=
 =?utf-8?B?WXgrWWRnenVQR1ZzOTlwb2Myb0ZLQmpoeFhHRytWaXM2Sjh6d3pyTm1kUGJ0?=
 =?utf-8?B?eTJ0dThaSEYxTTJXN0JsYkZzZXhDQ0w0M1RHVDRtUTA4ZXpoaldZUVFlTXRn?=
 =?utf-8?B?YXNHK2pTTUxEcTVpZlU2TUIrWXg2WG41RWNFYTUwLzlxcmNsZ283LzVNYnRO?=
 =?utf-8?B?UDNPOHBzbUJVK1l4TGNqY1RaYkdoMFJtaUp1RCtjZFMvdmY4bUdXRlJYWFpH?=
 =?utf-8?B?cVJnODZQdmtBc2NNVlBFc3NRR05vWlJLYkdWUkd3QU5kdU4vMVVOeEYrM3BQ?=
 =?utf-8?B?d0x2b1RPNE1zM0VtZ3B6d3RyYkxUNnRXaENZanpaK0NXc09xZThUZVducXJr?=
 =?utf-8?B?a1lXSGJ6azdDS2dGbHcwZVI1TUhiR2RuZHAyVUNqWkVFc0VTSjVieS9jMzRi?=
 =?utf-8?B?T056THpJYzJhUis2eXVmdnJWOUNUREFHZHJCMlVsSGlSV2VWTTRqYXdyekJT?=
 =?utf-8?B?cGVLZGh2UXJQM1lZSmJEdElyY3BtZ216SnB3Zk1PQllmVjlpT3ZXTnRrWVBU?=
 =?utf-8?B?QklMeko2QzFiYTU2cENzRHVKM1o3QlBKZU1ST2RCSUlTMUlvU05rV2txT3VT?=
 =?utf-8?B?NnJmUmhDQSsveVRiM05zMjd6QjhLMVBmVmg5cUpwcEZPaDRieXBnbVprZHdz?=
 =?utf-8?B?VW5iVUE3VGJQcWFjT1BQbXUzNmZtak1ZQTNrMmtSVFhsbm9BdUpKQ20vYlEr?=
 =?utf-8?B?VU4yZjludVZlK2NxdFN2cDhSaDdFejFWLzU3VzVKS05CbXN2ZEI2dlpWejQv?=
 =?utf-8?B?MnlSMHVMSmlCcFJFY05nUUhlWGZDQllkQmlKa1R5Uy9NL1ZwRENlcjBBdFlN?=
 =?utf-8?B?ZU9FSWNTMDc4S0JTdzV0dzFmblNLL2J6MjVXVmlEL3JiMW5ZejA4a0JYUGor?=
 =?utf-8?B?LzhzYkdpM25zZXllNU93SmtoR1IrNjJ2K1FCckRDZm9oUGpPMzRPWmF4cktw?=
 =?utf-8?B?N3JuV2hsWHJocUpFZVRMR2J3UDBSdjgwRG5ZcUNSSG9RQjlJWm9OOE9jdFNP?=
 =?utf-8?B?NDBUV1BnQnNXbzVhTUhETHFTdkdYRjNjbHVhcUh0QmtmcCtBVmpwazhTd3RL?=
 =?utf-8?B?RFZHbGNKeFdDNDdEbmhwcEl3WlhwMWRhNGp4eStkMnlKejNvWnZZdmM0SE5V?=
 =?utf-8?B?OWU0WnNwNWRnS2JIWmZZM04rSGh4SXVXV3BjZWwyNjhWU1JvRFM2R3A0cHR1?=
 =?utf-8?B?UXFpdWZPaUpkMEV6MDZjeXp1WGF1dXJzYm9hbXU4dEd1WjNvUms2aGdib1VZ?=
 =?utf-8?Q?yShUagpI7aUrnPtt8S?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f727ed32-f564-43ff-69a1-08df5893cb0c
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Dec 2026 21:06:28.8670 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zebkzsDMPw1HnEsTDQ186XD5SOQpkg7K0BtDscmLHSBJ8+9CqFRg4ryLyeeqtdze
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6099
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

YW1kZ3B1X2FtZGtmZF9ncHV2bV9hbGxvY19tZW1vcnlfb2ZfZ3B1KCkgcGlja3MgdGhlIEJPIHR5
cGUgZnJvbSB0aGUKZmxhZ3Mgd2l0aCBVU0VSUFRSIGFoZWFkIG9mIERPT1JCRUxMIGFuZCBNTUlP
X1JFTUFQLCBhbmQgcGlucyBvbmx5CkRPT1JCRUxMIGFuZCBNTUlPX1JFTUFQIEJPcyB0aGF0IGFy
ZSBub3QgdXNlcnB0ciBCT3MuIEZyZWUgZGVjaWRlcyBmcm9tCnRoZSBmbGFncyBhbG9uZSBhbmQg
dW5waW5zIGV2ZXJ5IEJPIHdpdGggRE9PUkJFTEwgb3IgTU1JT19SRU1BUCBzZXQuIEFuCkFMTE9D
X01FTU9SWV9PRl9HUFUgY2FsbCB3aXRoIFVTRVJQVFIgfCBET09SQkVMTCBvciBVU0VSUFRSIHwg
TU1JT19SRU1BUAphbmQgYSB2YWxpZCB1c2VyIGJ1ZmZlciB0aGVyZWZvcmUgY3JlYXRlcyBhbiB1
bnBpbm5lZCB1c2VycHRyIEJPLCBhbmQKRlJFRV9NRU1PUllfT0ZfR1BVIHVucGlucyBpdC4gQW55
IHByb2Nlc3MgdGhhdCBjYW4gb3BlbiAvZGV2L2tmZCBjYW4gZG8KdGhpcywgYW5kIHdpdGggcGFu
aWNfb25fd2Fybj0xIGl0IHRha2VzIHRoZSBtYWNoaW5lIGRvd24uIEEgcmVwcm9kdWNlcgp0aGF0
IGFsbG9jYXRlcyBVU0VSUFRSIHwgRE9PUkJFTEwgb3ZlciB0d28gcGFnZXMgb2YgYW5vbnltb3Vz
IG1lbW9yeSBhbmQKZnJlZXMgaXQgZ2l2ZXM6CgogIFdBUk5JTkc6IGRyaXZlcnMvZ3B1L2RybS90
dG0vdHRtX2JvLmM6NjQ5IGF0IHR0bV9ib191bnBpbisweDZkLzB4ODAKICBSSVA6IDAwMTA6dHRt
X2JvX3VucGluKzB4NmQvMHg4MAogIENhbGwgVHJhY2U6CiAgIGFtZGdwdV9ib191bnBpbisweDE5
LzB4OTAgW2FtZGdwdV0KICAgYW1kZ3B1X2FtZGtmZF9ncHV2bV91bnBpbl9ibysweDMzLzB4YzAg
W2FtZGdwdV0KICAgYW1kZ3B1X2FtZGtmZF9ncHV2bV9mcmVlX21lbW9yeV9vZl9ncHUrMHgyZjEv
MHgzNjAgW2FtZGdwdV0KICAga2ZkX2lvY3RsX2ZyZWVfbWVtb3J5X29mX2dwdSsweDhkLzB4MTEw
IFthbWRncHVdCgpVU0VSUFRSIHwgTU1JT19SRU1BUCBnaXZlcyB0aGUgc2FtZSBXQVJOLgoKUmVq
ZWN0IFVTRVJQVFIgdG9nZXRoZXIgd2l0aCBET09SQkVMTCBvciBNTUlPX1JFTUFQIHdpdGggLUVJ
TlZBTCwgc28KdGhlIEJPcyB0aGF0IGZyZWUgdW5waW5zIGFyZSBleGFjdGx5IHRoZSBvbmVzIHRo
YXQgYWxsb2MgcGlubmVkLiBVc2VyCnNwYWNlIG5ldmVyIGNvbWJpbmVzIHRoZXNlIGZsYWdzLgoK
Rml4ZXM6IGE4OTlmZThiNDMzYiAoImRybS9hbWRrZmQ6IGVycl9waW5fYm8gcGF0aCBsZWFrcyBr
ZmRfYm9fbGlzdCIpCkNvLWRldmVsb3BlZC1ieTogU2FpIEFua2l0aCBBdmVyaW5lbmkgPFNhaUFu
a2l0aC5BdmVyaW5lbmlAYW1kLmNvbT4KU2lnbmVkLW9mZi1ieTogU2FpIEFua2l0aCBBdmVyaW5l
bmkgPFNhaUFua2l0aC5BdmVyaW5lbmlAYW1kLmNvbT4KU2lnbmVkLW9mZi1ieTogUHJhbmVldGgg
VmFsbGVtIDxwcmFuZWV0aC52YWxsZW1AYW1kLmNvbT4KLS0tCiBkcml2ZXJzL2dwdS9kcm0vYW1k
L2FtZGdwdS9hbWRncHVfYW1ka2ZkX2dwdXZtLmMgfCA4ICsrKysrKystCiAxIGZpbGUgY2hhbmdl
ZCwgNyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9n
cHUvZHJtL2FtZC9hbWRncHUvYW1kZ3B1X2FtZGtmZF9ncHV2bS5jIGIvZHJpdmVycy9ncHUvZHJt
L2FtZC9hbWRncHUvYW1kZ3B1X2FtZGtmZF9ncHV2bS5jCmluZGV4IGE2NjE2NDQ3YWJjOC4uYzU1
ZWRiM2JmZWU0IDEwMDY0NAotLS0gYS9kcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9hbWRncHVf
YW1ka2ZkX2dwdXZtLmMKKysrIGIvZHJpdmVycy9ncHUvZHJtL2FtZC9hbWRncHUvYW1kZ3B1X2Ft
ZGtmZF9ncHV2bS5jCkBAIC0xNzg0LDcgKzE3ODQsMTMgQEAgaW50IGFtZGdwdV9hbWRrZmRfZ3B1
dm1fYWxsb2NfbWVtb3J5X29mX2dwdSgKIAkJYWxsb2NfZmxhZ3MgPSBBTURHUFVfR0VNX0NSRUFU
RV9QUkVFTVBUSUJMRTsKIAogCQlpZiAoZmxhZ3MgJiBLRkRfSU9DX0FMTE9DX01FTV9GTEFHU19V
U0VSUFRSKSB7Ci0JCQlpZiAoIW9mZnNldCB8fCAhKm9mZnNldCkKKwkJCS8qIEEgdXNlcnB0ciBC
TyBpcyBub3QgcGlubmVkIGJlbG93LCBzbyBpdCBtdXN0IG5vdAorCQkJICogY2FycnkgdGhlIERP
T1JCRUxMIG9yIE1NSU9fUkVNQVAgZmxhZyB0aGF0IG1ha2VzCisJCQkgKiBmcmVlIHVucGluIGl0
LgorCQkJICovCisJCQlpZiAoIW9mZnNldCB8fCAhKm9mZnNldCB8fAorCQkJICAgIChmbGFncyAm
IChLRkRfSU9DX0FMTE9DX01FTV9GTEFHU19ET09SQkVMTCB8CisJCQkJICAgICAgS0ZEX0lPQ19B
TExPQ19NRU1fRkxBR1NfTU1JT19SRU1BUCkpKQogCQkJCXJldHVybiAtRUlOVkFMOwogCQkJdXNl
cl9hZGRyID0gdW50YWdnZWRfYWRkcigqb2Zmc2V0KTsKIAkJfSBlbHNlIGlmIChmbGFncyAmIChL
RkRfSU9DX0FMTE9DX01FTV9GTEFHU19ET09SQkVMTCB8Ci0tIAoyLjQzLjAKCg==
