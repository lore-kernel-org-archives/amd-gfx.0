Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24BDE606A31A
	for <amd-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 19:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QrraEstz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA4C310F04A;
	Sat, 12 Dec 2026 19:01:26 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010063.outbound.protection.outlook.com [52.101.85.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0DDAC10E635
 for <amd-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 19:01:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rtm203xD95LPT45d44AibKr3KlqkFyB0aNu82EE30NCzBIx2aaSU+GwOknl0LApFcYb5HYNhJvN8O4xUZME/63sK+7MjF06BeYR4efghb3SNAV78PeRmS1HTygMmvziMrp3Ixo3H2reoW9Szu3y50hq3mH71oPgNp1K7IkajiDgSYe53x5+GEkDaYxPNlf6fKciwyZkcIaGeYdfLNf6jymHlic79QW/g3W1d3p9lOYqE8SonkYwuE+c+QB+wR6AOq/9ADIyAGuRHF/6iMyk9Le5Iujb28j1YuICRl6a8yA0JGT/qDrn327+ZCfeKzZduaELv+udHdgDPdCoJP/PCUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cv+6h9XE8Bc2iopxSMdHFJGY8oWEkVaevh2qRGg/+yc=;
 b=nuGadwchYoErMoOw49aSQ1CN097Ox2hHmgCmNP13b1Dcvn+gTQahxCIYBmLY0jbifobt4ApP8k/SSk0xx7/5uQfsR3axvsAGwwOz+LjTCNyfa4fNYI+cQ75Cmz5OVrJKfyMRhGIdxlGtcPVAN9HdRtFSv3vWHVC5VyGpjnquS/sIbc/9zgKiCOqY+ua0FooV+BLM2H4GmAvsTaSqP4OgMFRSijb/kRlVxTqKlT0ZHb/IPAVH946r8v37QsSPf6ywYZehEATvIE1SG9MrxYsg6sNgWjsX3jB6UqFc4LFyK14uROX5vpAeVAfDz7PDzGr5mHwgZgkPmeEJ+D6U0Wr6sA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cv+6h9XE8Bc2iopxSMdHFJGY8oWEkVaevh2qRGg/+yc=;
 b=QrraEstzQSgTkfMIv/pIPW69wEEqAT1zwJMOj0xy4Yuv7xDCJ7Bsi7oueBJm2THv65ScgGTngOE6sea4FA2Dv2oXrNoz+0qBoSG1DIesHoDaFKVAiN7/2hcIAKCN7VdmKhg28CEv8v8nKwOKmrCMndfl111qmbmUW8Xy/awpDlU=
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by CH3PR12MB8726.namprd12.prod.outlook.com
 (2603:10b6:610:17b::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sat, 12 Dec
 2026 19:01:07 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Sat, 12 Dec 2026
 19:01:07 +0000
From: "Vallem, Praneeth" <Praneeth.Vallem@amd.com>
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Kuehling, Felix" <Felix.Kuehling@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Koenig, Christian" <Christian.Koenig@amd.com>,
 "Yang, Philip" <Philip.Yang@amd.com>, "Averineni, Sai Ankith"
 <SaiAnkith.Averineni@amd.com>
Subject: [PATCH 2/6] drm/amdkfd: reject devices without a VM in the map and
 unmap ioctls
Thread-Topic: [PATCH 2/6] drm/amdkfd: reject devices without a VM in the map
 and unmap ioctls
Thread-Index: AQHdimsj9plORzCvOUKCl/krph0nuQ==
Date: Sat, 12 Dec 2026 19:01:06 +0000
Message-ID: <f0fc72f3f229ec12e83328a4b6c26a3d55d87cd6.1797102002.git.praneeth.vallem@amd.com>
References: <cover.1797102002.git.praneeth.vallem@amd.com>
In-Reply-To: <cover.1797102002.git.praneeth.vallem@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV2PR12MB903269:EE_|CH3PR12MB8726:EE_
x-ms-office365-filtering-correlation-id: ee98a239-d579-40d0-414a-08df58824770
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|5023799004|261009223027099003|38070700021|22082099003|18002099003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261022075727099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info: L7cRI91ta/B3T3VHYXJkekC+YOYLksmrAgT+iGxhbAMsR6n5seVvGPvhJBBg+dp1/arRt/4Prath7BfGX0ogDOYAtsbDZXekq1rsOy+VuWUMYqxFduL97M+F2EO+usCfnWtckebER3yChKglilee1OlAGBtjLPfRLj5Dvdhly7rUT1Z3bXyZB+ak+fW9Ei4lqEgARJLON/pUe0lVcOkigWUxaHFq7QWiEvEjBdpKdNuCoMU88xwT+vNg2QYCdhyqbeza3C4ckV+6i7U/Imn5mBjZ3DgoTTOoFuDEBJQEYA+AolXIsbt9CLSGGnUF8kyjZye3oI1gsURltRf4nIAqPd0h8ZRKPNpHqMaZlo4a7y9Eg5OJj99yq4WtCagWsDr5/a1f1B9u35k77NuhHQDzCrwjelad0+2B5VuqGQmbBl446w2zJ03LChR3lnHA8rP4TNA/2DV+LbjrgW20OGYfqsS4SPpl4nCXGqjQF3qpeVyXTdMJogkfaif1zBw5Dx8nccVUzooVO66QNFSvhcrEf8tJ8LLc8678FqB4m+LJsKQViX0V6BhYR75NNbf9TzJFWklpcO3+BojRbPMXRccuAvnoNw9rYY18SXN32wCPJhiI1Ofum9mqiXbd5iFJbkENtIxIxjZq58qIrtuPnRySALf+zh5p/nYlh6Jf90/ivbAEOK3gG6UyGsGzv9t7hG0ukNwtmjMXgtT9Zx+FOYKGd0CMJIvKgSQP8OR31fN/KFE=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(5023799004)(261009223027099003)(38070700021)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022075727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ajltK3NJUkRPekRaZWdRQysxbytGQkFVYkRBM2ZINlhhWHg0UGpMYW1FeE9P?=
 =?utf-8?B?VTJHSU8vdURhd3ZldncrbEx1R2RBTjAyL3ZaMkJ1VWlISThDOTlheVpPZ25u?=
 =?utf-8?B?b0h1OUJtUXBveHVzbmpoNWp4SnBMaHVOcmpvTy85UjlMdk53QklCRFFRM3hE?=
 =?utf-8?B?T1lqMzJZUmJBUjRBbEJhSms5NFg3NHB1Q2lqVEw0d2trMjViN2UxQmVnaW05?=
 =?utf-8?B?SFhOL2s4Y3RickV4RVA5aEd2bjZjZFQvckZDc3JMWGgyWmhTM2phdFlOVFR5?=
 =?utf-8?B?YmluZTdPWXpTRWgwOGJuMWk0UlRRNWlkY0ZvL3dTRlM0S3NML3FJMnRVbHUw?=
 =?utf-8?B?N0NnYTQ3QmhKNXY0bzE1ay9PYW13bnRZM1BNd3JCVnQxa0ExdWFuQ0VZRlMv?=
 =?utf-8?B?Sk5RK0tQb1lsUXVKcWs2R1EzZjRkNUROVFJXOWpKUGhVSmd4SlpKL2Q0VUZU?=
 =?utf-8?B?Nm9sV2RuY2NwUTBuUlQ4Z3JYaC84QkQwQVcrMFh0MC9NSjdLRHcyQnEzTk04?=
 =?utf-8?B?UmdJUzVLR3IxMWRESHAvdGU0VGVzWmZhWlR3d2xLNUJHRFBjRldzVTRVUGo4?=
 =?utf-8?B?eVBJcmxnK0pJZ3Y5dmJxR1luZUZHY1lIOGl4ODJkankzeTdxQzhrUnVaWWRH?=
 =?utf-8?B?Rmw0VzVBNjBVdzF0MURsVDVjWkk0Ym96WDRZL0VROWY4cUY2OWVFbjlPRVpB?=
 =?utf-8?B?QmIzbGphbVhXeHY1RGthT3BXSTUzQzFkbWt1ak1WM0RzdHZHZHB6cVF3NW1s?=
 =?utf-8?B?OXRDckZoaVdGNlZxdHBKa09YRDJ5bjcwMFFQeDcwUFR3QS9NNmpaUnI5V1JX?=
 =?utf-8?B?cHVsU1ZYVUdjcmdBbHZLYUQ2TFBlRWQwTTROQ1dBMWt6ZXR5Skp0VzIvVEtH?=
 =?utf-8?B?Q285TldxSjdRMEZJQU5uUHFKZUNxSm9hUHlLVVl2K3p0SHlKbjE4cE9KTkxZ?=
 =?utf-8?B?UmtrMENETUdtTWIrRGZnYVJuVWZsY0E3R3ArS2hCTmdGZEJTcUdaNnY5ZnJB?=
 =?utf-8?B?RDBQU0U3ZXRTUzlOa3Z4bVEvdWhtRW1ReUh0eDlTYmFrdDdVWUlPT2t4KzJs?=
 =?utf-8?B?QmlRMzUveUFsVW5OdWhPUnlPUVBrVllWWDFPQmUxNm9RMmJlcjcvODA3SnYy?=
 =?utf-8?B?c0xvMlVkVk1ObGVQRFcyV0xPRzU1Mmhtek1GWGp6bjlBYTRZSWMvRk9Eampn?=
 =?utf-8?B?TUVNR1p2UlAyWFVzZE1yTkk0WlhPTWUrQXA0T0g5TDhOUEM3bERFcDN3TnZD?=
 =?utf-8?B?eW5FMTlqaFo4cEtPU3RhSzdQUUo5OCs5NzRHeVJ1eGw1NnczUVgrQ0daZWYx?=
 =?utf-8?B?YlF1bjd4b2dFNWttNXpEWjRIbDVrMHFCTzVvZnRoLzdJRkxSVVBoUUJBOHQ2?=
 =?utf-8?B?R2htQWxseFY0L3VwRXgxeG05b1daOVRjOHhtUVNqVVpLL3lMeGJGdEE3N2tW?=
 =?utf-8?B?UkxlZDdLeGpxWms2d2ZSajAyUE5UUVZid3h5ck5UOFJEa3FDako2bDFnSUhL?=
 =?utf-8?B?SWdZd0JmU3I3T2w3aThWWjNiN3FzbXBPNTl6aFNONUhONzZFdlFzdUlsSkNE?=
 =?utf-8?B?Qy92clhLMnNQOXNBTThSZ3VrNllPNWd2bU4ySUxnRTlvWngwSUJBY2hkcDdS?=
 =?utf-8?B?ZjJUODRwSGZOaEIwczF6WThlcTVWSEdSSkYyM2xXOFpXZ3VvZi9ndEFVNG1r?=
 =?utf-8?B?TVdNTXNISDJJRmd0ajJ0cGJTdXpKZDhZd2Z2UlozZXk2NXl3OTRBbytoYnlM?=
 =?utf-8?B?M0JNK25OanhzRDk2TThweXk0WkNrNW9GWXlPaSsrVU5Sd3kyZFMxMjJRMzJk?=
 =?utf-8?B?bGdyaElvTS9Tend0OFdiVm5CYnJYdXVXMWN1L3dlQjdmOWZaUEladFl6RVVJ?=
 =?utf-8?B?bzBTU25qQVI1QzhPTVFpSUJCVXRzb1lNcnZoNlg3cmRkUW9hNWpOOG5sdHhq?=
 =?utf-8?B?aUt5dU05Q2NzVU1uWjBOYXk3bVZKTk1jZFE5YlVhM2YweTArYUI3TXd4Wjcy?=
 =?utf-8?B?Si9EWTB2R2Fvd0kxM0grSk16TkM1ZzlvNmEwbVJMUXZjNGVLbldYTUFudWNB?=
 =?utf-8?B?T1g2QzF6ZFlZMm5iakw2MmNZZmMxZ1pBYTYvVGRvdHl4ZnNuUHFZZVBad2RZ?=
 =?utf-8?B?dUxFeWhrRDhrNjVoMUkyQUduZ1BqdHcyTVI0cWcxRGlHRGdmbXRmbmFaYmpw?=
 =?utf-8?B?ZGVFejMxbXNQQS9kWGV3K0J6UjBka1hEQzdwZnJPZFdXNXVnQWVKcXlHbll0?=
 =?utf-8?B?UlA0WFljQ3ZzY3ZJNjI3UHFrRGxVL2daYXcwM205MXJlTDhUSUFSR3pzMzFS?=
 =?utf-8?Q?WjD7uv3KUzxiJzlpqu?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ee98a239-d579-40d0-414a-08df58824770
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Dec 2026 19:01:06.0289 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 097HnNatzwKNOcctIvgbQSxdzNJz46iBK5QWVqf2sR72FlkNPUcs1QjzKXrragF1
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8726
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

QSBwcm9jZXNzIGhhcyBhIHByb2Nlc3MtZGV2aWNlIGZvciBldmVyeSBHUFUgaXQgY2FuIHNlZSwg
YnV0IHRoYXQKZGV2aWNlJ3MgZHJtX3ByaXYgc3RheXMgTlVMTCB1bnRpbCB0aGUgcHJvY2VzcyBj
YWxscwpBTURLRkRfSU9DX0FDUVVJUkVfVk0gb24gaXQuIGtmZF9pb2N0bF9tYXBfbWVtb3J5X3Rv
X2dwdSgpIGFuZAprZmRfaW9jdGxfdW5tYXBfbWVtb3J5X2Zyb21fZ3B1KCkgb25seSBjaGVjayB0
aGF0IGVhY2ggZGV2aWNlIElECnJlc29sdmVzLCBhbmQgdGhlbiB1c2UgZHJtX3ByaXY6CgotIHRo
ZSB1bm1hcCBsb29wIHBhc3NlcyBpdCB0byBhbWRncHVfYW1ka2ZkX2dwdXZtX3VubWFwX21lbW9y
eV9mcm9tX2dwdSgpCiAgd2l0aG91dCBiaW5kaW5nIHRoZSBkZXZpY2UsIHNvIG5vdGhpbmcgY2hl
Y2tzIGZvciBhIFZNOwotIHRoZSBtYXAgbG9vcCBiaW5kcyB0aGUgZGV2aWNlLCBhbmQga2ZkX2Jp
bmRfcHJvY2Vzc190b19kZXZpY2UoKQogIHJldHVybnMgLUVOT0RFViB3aXRob3V0IGEgVk0sIGJ1
dCBvbmx5IGZvciB0aGUgZW50cmllcyBhdCBvciBhZnRlcgogIG5fc3VjY2Vzcy4gVGhlIFRMQiBm
bHVzaCBhZnRlciB0aGUgbG9vcCBjYWxscyBrZmRfZmx1c2hfdGxiKCkgb24gZXZlcnkKICBlbnRy
eSwgYW5kIHRoYXQgZGVyZWZlcmVuY2VzIGRybV9wcml2X3RvX3ZtKGRybV9wcml2KS4KCkFueSBw
cm9jZXNzIHRoYXQgY2FuIG9wZW4gL2Rldi9rZmQgY2FuIG9vcHMgdGhlIGtlcm5lbCB0aGlzIHdh
eS4gQQpyZXByb2R1Y2VyIHRoYXQgYWxsb2NhdGVzIGEgYnVmZmVyIG9uIG9uZSBHUFUgYW5kIHBh
c3NlcyB0aGUgSUQgb2YgYQpzZWNvbmQgR1BVLCBvbiB3aGljaCBpdCBuZXZlciBhY3F1aXJlZCBh
IFZNLCBnaXZlcyBmb3IgVU5NQVAgd2l0aApuX3N1Y2Nlc3MgPSAwOgoKICBCVUc6IGtlcm5lbCBO
VUxMIHBvaW50ZXIgZGVyZWZlcmVuY2UsIGFkZHJlc3M6IDAwMDAwMDAwMDAwMDAwODgKICBSSVA6
IDAwMTA6YW1kZ3B1X2FtZGtmZF9ncHV2bV91bm1hcF9tZW1vcnlfZnJvbV9ncHUrMHgxYS8weDE3
MCBbYW1kZ3B1XQoKYW5kIGZvciBNQVAgd2l0aCBuX2RldmljZXMgPSBuX3N1Y2Nlc3MgPSAxOgoK
ICBCVUc6IGtlcm5lbCBOVUxMIHBvaW50ZXIgZGVyZWZlcmVuY2UsIGFkZHJlc3M6IDAwMDAwMDAw
MDAwMDAwODgKICBSSVA6IDAwMTA6a2ZkX2lvY3RsX21hcF9tZW1vcnlfdG9fZ3B1KzB4Mjg2LzB4
MzcwIFthbWRncHVdCgpGYWlsIGJvdGggY2FsbHMgd2l0aCAtRU5PREVWIHdoZW4gYSBkZXZpY2Ug
aW4gdGhlIGFycmF5IGhhcyBubyBWTSwgaW4KdGhlIGxvb3AgdGhhdCBhbHJlYWR5IGxvb2tzIHVw
IGV2ZXJ5IElELiBUaGF0IGlzIHdoYXQgTUFQIGFscmVhZHkKcmV0dXJucyBmb3Igc3VjaCBhIGRl
dmljZSBhdCBvciBhZnRlciBuX3N1Y2Nlc3MsIHNvIGJvdGggaW9jdGxzIG5vdwpyZXBvcnQgaXQg
dGhlIHNhbWUgd2F5IHdoZXJldmVyIGl0IGlzIGluIHRoZSBhcnJheS4KCkZpeGVzOiA1ZWM3ZTAy
ODU0YjMgKCJkcm0vYW1ka2ZkOiBBZGQgaW9jdGxzIGZvciBHUFVWTSBtZW1vcnkgbWFuYWdlbWVu
dCIpCkZpeGVzOiBiZmZhOTFkYWRmNTkgKCJkcm0vYW1ka2ZkOiBzdGFydCB1c2luZyB0bGJfc2Vx
IGZyb20gdGhlIFZNIHN1YnN5c3RlbSIpCkNvLWRldmVsb3BlZC1ieTogU2FpIEFua2l0aCBBdmVy
aW5lbmkgPFNhaUFua2l0aC5BdmVyaW5lbmlAYW1kLmNvbT4KU2lnbmVkLW9mZi1ieTogU2FpIEFu
a2l0aCBBdmVyaW5lbmkgPFNhaUFua2l0aC5BdmVyaW5lbmlAYW1kLmNvbT4KU2lnbmVkLW9mZi1i
eTogUHJhbmVldGggVmFsbGVtIDxwcmFuZWV0aC52YWxsZW1AYW1kLmNvbT4KLS0tCiBkcml2ZXJz
L2dwdS9kcm0vYW1kL2FtZGtmZC9rZmRfY2hhcmRldi5jIHwgMTIgKysrKysrKysrKysrCiAxIGZp
bGUgY2hhbmdlZCwgMTIgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2Ry
bS9hbWQvYW1ka2ZkL2tmZF9jaGFyZGV2LmMgYi9kcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGtmZC9r
ZmRfY2hhcmRldi5jCmluZGV4IGI2MTZlOGM2N2U0Zi4uOTE5NjIzMzEzZjYxIDEwMDY0NAotLS0g
YS9kcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGtmZC9rZmRfY2hhcmRldi5jCisrKyBiL2RyaXZlcnMv
Z3B1L2RybS9hbWQvYW1ka2ZkL2tmZF9jaGFyZGV2LmMKQEAgLTEzODcsNiArMTM4NywxMiBAQCBz
dGF0aWMgaW50IGtmZF9pb2N0bF9tYXBfbWVtb3J5X3RvX2dwdShzdHJ1Y3QgZmlsZSAqZmlsZXAs
CiAJCQllcnIgPSAtRUlOVkFMOwogCQkJZ290byBnZXRfbWVtX29ial9mcm9tX2hhbmRsZV9mYWls
ZWQ7CiAJCX0KKwkJLyogVGhlIFRMQiBmbHVzaCBiZWxvdyB1c2VzIHRoZSBWTSBvZiBldmVyeSBk
ZXZpY2UgaW4gdGhlIGFycmF5ICovCisJCWlmICghcGVlcl9wZGQtPmRybV9wcml2KSB7CisJCQlw
cl9kZWJ1ZygiR1BVIDB4JXggaGFzIG5vIFZNIGFjcXVpcmVkXG4iLCBkZXZpY2VzX2FycltpXSk7
CisJCQllcnIgPSAtRU5PREVWOworCQkJZ290byBnZXRfbWVtX29ial9mcm9tX2hhbmRsZV9mYWls
ZWQ7CisJCX0KIAkJLyoKIAkJICogVGhlIFRMQiBmbHVzaCBiZWxvdyB3YWxrcyB0aGUgd2hvbGUg
YXJyYXksIHNvIGV2ZXJ5IElEIGlzCiAJCSAqIGNoZWNrZWQuIFRoZSBmaXJzdCBuX3N1Y2Nlc3Mg
d2VyZSBtYXBwZWQgYnkgYW4gZWFybGllciBjYWxsLgpAQCAtMTQ5Myw2ICsxNDk5LDEyIEBAIHN0
YXRpYyBpbnQga2ZkX2lvY3RsX3VubWFwX21lbW9yeV9mcm9tX2dwdShzdHJ1Y3QgZmlsZSAqZmls
ZXAsCiAJCQllcnIgPSAtRUlOVkFMOwogCQkJZ290byBnZXRfbWVtX29ial9mcm9tX2hhbmRsZV9m
YWlsZWQ7CiAJCX0KKwkJLyogTm90aGluZyBjYW4gYmUgbWFwcGVkIG9uIGEgZGV2aWNlIHdpdGhv
dXQgYSBWTSAqLworCQlpZiAoIXBlZXJfcGRkLT5kcm1fcHJpdikgeworCQkJcHJfZGVidWcoIkdQ
VSAweCV4IGhhcyBubyBWTSBhY3F1aXJlZFxuIiwgZGV2aWNlc19hcnJbaV0pOworCQkJZXJyID0g
LUVOT0RFVjsKKwkJCWdvdG8gZ2V0X21lbV9vYmpfZnJvbV9oYW5kbGVfZmFpbGVkOworCQl9CiAJ
CS8qCiAJCSAqIFRoZSBUTEIgZmx1c2ggYmVsb3cgd2Fsa3MgdGhlIHdob2xlIGFycmF5LCBzbyBl
dmVyeSBJRCBpcwogCQkgKiBjaGVja2VkLiBUaGUgZmlyc3Qgbl9zdWNjZXNzIHdlcmUgdW5tYXBw
ZWQgYnkgYW4gZWFybGllciBjYWxsLgotLSAKMi40My4wCgo=
