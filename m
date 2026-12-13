Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A0E606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 01:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AZZrp2Hy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 59E6410F09D;
	Sun, 13 Dec 2026 01:56:11 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010029.outbound.protection.outlook.com
 [40.93.198.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8594510F09D
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 01:56:05 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RR0EgGMIEMSuUMRYAf7CzwvLAbM2EnoqkagOimgdH1vwDOq7wGFYdYBZONdWfSXTD+7mw9m4XzCXilXTKMKVkXMPreZ7Bznql7GCGy67Z7wwcA97Fa0QqqdbK0EX+O2207We5t5syXo9HsoNK6+3eWyquiXsYIVuGBKo3uV0fRBnMiTMZtsc9JfE3RfNK4wlou7bUTlIg0kLj9CPxSJFe6Ltrb9S5UVNKxMgsw5Ea+SEJk3WHQorXQ/e3q6z2zMr10gM6uYH+eHT7Qhkp9Ilam9153cf2NDu+eQHzNSynQDXiu9DFwCcO4P+wBrPps0a/gehNZz5gDy+ecLDwSFqVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1WpY4D+jvQnwyahBHyf51Yzhl8+WwTWR4VZ6PABGAio=;
 b=mGmfuChke2BR3/pQtvR/yl+uejhe12c/SZdXpfxrenm65gFk7bdXgmr6vRQ81AKRK6yidIfx867AbfblcxJnF5cjj3+dj5xgkSCRmr+qZNCDDrvUu6q1nqrQu1VxKDUfx8jfXQCp5bv9xOckjGP1vofhVa/OizPeTh4MmABlQ9PqQf0Zdf0oecgflhcOv3106soOtSOSWdaW6qQG7u2XGHhi5u1tazf9cUrKhrkmiAylOuzp6YaLIjtRKqhT+xL+4n6pBcjGR8cc1JmUZHEiS2WK51rRBY/NuhUuu66reG9Cl5agZjAQMVOpU5OeuoDlFKH1WaL60/Hiq4jx5xefuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1WpY4D+jvQnwyahBHyf51Yzhl8+WwTWR4VZ6PABGAio=;
 b=AZZrp2HyX9NEX3M9tVMp93s/MQ4vYePn4ew4xgGQDlz6/iGYjMuh3jv35Vb7RYGu/cic+f+9RjhjizBE7hZBOGa/Phfm/yt2wJUxIvyzqsyPW67p5eLdLDyKKSM722jU1o9TnCHXja64CG1c4yv61sdY2q3gM5kTksb5tP1gvuE=
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by LV2PR12MB5749.namprd12.prod.outlook.com
 (2603:10b6:408:17f::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Sun, 13 Dec
 2026 01:55:47 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 01:55:47 +0000
From: "Vallem, Praneeth" <Praneeth.Vallem@amd.com>
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Kuehling, Felix" <Felix.Kuehling@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Koenig, Christian" <Christian.Koenig@amd.com>,
 "Yang, Philip" <Philip.Yang@amd.com>, "Averineni, Sai Ankith"
 <SaiAnkith.Averineni@amd.com>
Subject: [PATCH v3 2/5] drm/amdkfd: reject devices without a VM in the map and
 unmap ioctls
Thread-Topic: [PATCH v3 2/5] drm/amdkfd: reject devices without a VM in the
 map and unmap ioctls
Thread-Index: AQHdiqUSZ1BdJatADUe646PF6YoioQ==
Date: Sun, 13 Dec 2026 01:55:46 +0000
Message-ID: <37ab82617ed6d856b3130997f7aab1861062f01f.1797115442.git.praneeth.vallem@amd.com>
References: <cover.1797115442.git.praneeth.vallem@amd.com>
In-Reply-To: <cover.1797115442.git.praneeth.vallem@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV2PR12MB903269:EE_|LV2PR12MB5749:EE_
x-ms-office365-filtering-correlation-id: 92f6b937-e30d-4ed0-44dc-08df58bc34be
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|38070700021|261026140227099003|261022075727099003|261021121427099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|10067099003|56012099006|5023799004|11063799006;
x-microsoft-antispam-message-info: 2iEaq+DltimE3EfFDCOr97a09dfhAerxyLpNENK2JoH+ogGmRMgUzg0o5tBPopD+gvbJygdwXpKbqmG/IYJe4DMBdfuuT627aA2AF9t8+evWmsRPbwfDaMmPhvj0r3fIb1x/x6OjcQy74ZiUdyOPyAkPi08Ie8S7/sR8SPkeGN755P2LjzFNUSdKKBPIajfcaQERW81kWwM17Q3/zUOofA4GIlrJ0G8R1bXhOItqfrveppaVKTQAm9+DiyHK0Ka1Myhpyf5sTjJeG3qtMrM2nNSWRDgjm0nnoFxp6E1tvYDcEPOB//xTuIhf3Gwb5pcB/h43Y9IvA7UBUS4nVIjDQDXJRL4b0FXpuz63GzSuABLJuYoyC4ARwRyMfxyxA/UMyVOldz4GuB8ZQ7wHdcQodktTjKdvmNgA+J2JvSTVyBH6FzEXEtzOdxKT0zkNGtflbiE2vP/JyWHcWfLFsZWgSVlgsT8nDrHqNWnjseiazg/UyHU/JdMmhd3EaIrNY4sZmovSoXBT5OXmXV/4Jrb3O5iC88SFCT+reFgwIHRnAzkAROi2p9rKsdci7B2yLBPcSXfUBtPgms8+P50diOyMo9Q1zxoDvHEkM0J9tCY6fTS3jCHx7jonvSMHIJEY7lBUfbzLPwTX2me60falDX6RoU3sF0eIJpzGeujI/qm4/FsR3/ZMEedaeClQXr6nZh8xUzP671uwjQP60W0252LaDT+Q7gl/kFEHz5n7iAxImXY=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(38070700021)(261026140227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(10067099003)(56012099006)(5023799004)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?enZrakl3Qmk2K0E2Y0tUMlh4RDFPRStaaTRkWU5vQ24wdk9TLzdxQ2FOckpR?=
 =?utf-8?B?RDVOdEw5ekxtZHlwUU91bzc5ZHRPNkNtTW5jMEdoQTM3SmNQTnVQVDRTNVZw?=
 =?utf-8?B?VEtEZnl5cjIyQUkyMzloOHlTMFc0NmZIUGZLY0FmcVRjc0FRV0Y1aERGaUli?=
 =?utf-8?B?U3lKRlhqYkJQYXJZZTJtd0RsOUdXQkU1T3NRbTVkcCtaNU5RS28wZ3kyWnRz?=
 =?utf-8?B?VVRsZnF3VGdMVTVPM0didHhpZjN2Z0xRUzlSRlNIMDJISVJuVjI4RUhvTC9H?=
 =?utf-8?B?NUlhTHNjSFI2TmdabFY0WjhoVTE3T09hWHhBV1JaM2tFUHA4UklWaXh5ands?=
 =?utf-8?B?bFVjSVljYTREdGFTZC8zWUZmN3krQmExcTIwbVorZEloVkhXd0xMY2lsNEdV?=
 =?utf-8?B?OXQyTXFDNVhNVFZaTmtONTFveEhNdGJDZGowaTA3Z0RjZ0VaUlBwMVRVUHVq?=
 =?utf-8?B?TWRlaDI1R09UM3htRTZIM2pyZldFZ0VhN1hqYkhTSmp0RHgwUEx3TVZlZVZR?=
 =?utf-8?B?dWxZbFhpNHdoejJsZ3ZPN0dFOS9HSnpuU010NDIvWEFEM3JEaW01SFhEWmNK?=
 =?utf-8?B?cWxRVmFxazlOVXdQWTlQM3cxSjlqbzlJRkk4UCtuejhBK2ZuUDhDbWYyZ0U1?=
 =?utf-8?B?b01xT3o5dHhyOG8ra3JQVEFySXlhWlVLV1BMRmxjZjVuZnZHak1HdVAvMjlw?=
 =?utf-8?B?RFlPa0FWZVlKZEtiTWR2eE5TWW81Ti9NbGM1OEt2UkRHTy8xRVZCdjltU05C?=
 =?utf-8?B?WnFFdmF4bHFzT0pNREl6eWtCb0NHWVM3Wjg2OEZBdXhRY0l0bTJSVHNHTFhz?=
 =?utf-8?B?QnZPSnRUTzNIOXNRanpzbWYxK0FXbkhrNGN3QzM5RHBaUlVuNTNBbXp3aFI4?=
 =?utf-8?B?NU5oS3puYTl2aTFkYWR5T3NpcXBNWmhzbUhzTDdlZWJzYW1rQlUrMUV5eVlN?=
 =?utf-8?B?UUg4UGU0aS9QaHg1ZmJIQzNsZFFBS01LbWE3M01yY0ltS25uMWVmMTd2eS96?=
 =?utf-8?B?UXJ2WExoZ2ZkTElyWHVBWm1Xb0VTOUlQUVBuT3RJYXppK0tvSzFWdWF4c3h4?=
 =?utf-8?B?eDBUM2hzUmc1NVVOUkppNEt5d1hzK0diM2xLZTV2ZnNNYzFZVlhDMU41bVYr?=
 =?utf-8?B?MWFFK2tTMVd4bStac3hsdjZIRXFNTEJmcDF4WGExV1lIMmFnRGhNeVpjMWNo?=
 =?utf-8?B?V1QwWGRCd05ETlNmZy84d24ya1cvbnJodHdneTR3dTB5UjMzTDEyQ3l3VEkz?=
 =?utf-8?B?V2lXV1U1bjdEdm5SaEtuMHF6enFteTh3a09EMXNiUDRieWdwalEveTkydWd6?=
 =?utf-8?B?TUY2OWxveUltN0VuNHNZaGlZQ3B0NFZTaGJNRjVRKzd6aFFzZERxS1BPaTkr?=
 =?utf-8?B?dVpwd3BmVkFmcTFqRFJBeUdhMG5Id3U5ZXJhZHJPTEZ1VnJ4RXVNdm55M1R4?=
 =?utf-8?B?QUw4QVBrZnpWOEU1aUZ2WkhEOEtQZmw0R1cvYjZsc1V2dkV4bk51bWc3TURF?=
 =?utf-8?B?Z3g3NjVJSFNmUkh2NUF5dHVOWDYwcHY4TXlTTk5jckp1SXJkakJWb1dGa0th?=
 =?utf-8?B?WHZPT3YrZUo3UmwzZ2FhWkMvRGFyTjVnN3pDeks5Qy81aVpZVW5lRDdnUkdW?=
 =?utf-8?B?N3dMOWUxeFVJTlRKOEtrQXl6NGpGd004V0owRUg1cXlJMzNLTWVQd0tnajJi?=
 =?utf-8?B?K3ppUjFQbEMwQlZja0w3eVRMUkFuRFdkS0lrMTdoeXNsdVh5azJudERqV24z?=
 =?utf-8?B?b0xucTZ0bzdTOER2MnpxbnRTNURrTzBzOWpDQnp4ZzBvVlFjNXFQTFFrQ3Ni?=
 =?utf-8?B?ci8yWCsvbk84aTZNSHM0R3BoOUFzV0tuWlF0cWI5SUNDckRnVlUyWTUxNWNB?=
 =?utf-8?B?dVY2VHYyU3VpcnVBMVdnMU1VL1BOL1NSUXpUdXk1Y2NQZXR5UEtFNC9qTzZu?=
 =?utf-8?B?d2VBYm9ZeHFvY296cjAvZGtKbm1XTHpLaUg3Q3VpRWdVWUF4bFcvNkJheGZI?=
 =?utf-8?B?d1U2aTRVd3Q3NlVJNGdhMHNZYmhqNjM2ZExGaUlqbTFmYTFTTWZROXJGMWpm?=
 =?utf-8?B?UndtTGN5YlpRc3BueDN5WXk1cmdPUStQdHVjRzQvdlpIT0N1SlZ1a0d1ZUpp?=
 =?utf-8?B?Y2t1ZmZxQmdadjRuLzJUUGRkQUhIL2ZkWEVQUzRmbStIQVRtSCtOeHdaNE94?=
 =?utf-8?B?VVh4Q25FRk4xaEhybVl3MnlROUtNWEFXanozLytOdzZuRDljam5DMVhIRWNJ?=
 =?utf-8?B?aVh1UTh0aTZLZ1RWOUpnZUYxT29nZTlwcDdxaG1FMis2aW1qNjJOUlAvOG00?=
 =?utf-8?Q?nW9nHcfufLVsdrPx05?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 92f6b937-e30d-4ed0-44dc-08df58bc34be
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 01:55:46.9426 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: IGGjTpUvEADmDCw/6shaxm+nPgWGwGYZzqVA/g5YIFcdkglvGqUbOu+osKfUHUBD
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5749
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
dCBvbmx5IGZvciB0aGUgZW50cmllcyBhdCBvciBhZnRlcgogIG5fc3VjY2VzczsKLSB0aGUgZmx1
c2ggbG9vcCBhZnRlciBlYWNoIG9mIHRoZW0gcnVucyBvdmVyIGV2ZXJ5IGVudHJ5LCBpbmNsdWRp
bmcKICB0aG9zZSBiZWxvdyBuX3N1Y2Nlc3M6IE1BUCBjYWxscyBrZmRfZmx1c2hfdGxiKCkgYW5k
IFVOTUFQIGNhbGxzCiAga2ZkX2ZsdXNoX3RsYigpIGFuZCBhbWRncHVfYW1ka2ZkX2dwdXZtX2Rt
YXVubWFwX21lbSgpLCB3aGljaAogIGRlcmVmZXJlbmNlIGRybV9wcml2X3RvX3ZtKGRybV9wcml2
KS4KCkFueSBwcm9jZXNzIHRoYXQgY2FuIG9wZW4gL2Rldi9rZmQgYW5kIGEgcmVuZGVyIG5vZGUg
Y2FuIG9vcHMgdGhlCmtlcm5lbCB0aGlzIHdheS4gQSByZXByb2R1Y2VyIHRoYXQgYWxsb2NhdGVz
IGEgYnVmZmVyIG9uIG9uZSBHUFUgYW5kCnBhc3NlcyB0aGUgSUQgb2YgYSBzZWNvbmQgR1BVLCBv
biB3aGljaCBpdCBuZXZlciBhY3F1aXJlZCBhIFZNLCBnaXZlcwpmb3IgVU5NQVAgd2l0aCBuX3N1
Y2Nlc3MgPSAwOgoKICBCVUc6IGtlcm5lbCBOVUxMIHBvaW50ZXIgZGVyZWZlcmVuY2UsIGFkZHJl
c3M6IDAwMDAwMDAwMDAwMDAwODgKICBSSVA6IDAwMTA6YW1kZ3B1X2FtZGtmZF9ncHV2bV91bm1h
cF9tZW1vcnlfZnJvbV9ncHUrMHgxYS8weDE3MCBbYW1kZ3B1XQoKYW5kIGZvciBNQVAgd2l0aCBu
X2RldmljZXMgPSBuX3N1Y2Nlc3MgPSAxOgoKICBCVUc6IGtlcm5lbCBOVUxMIHBvaW50ZXIgZGVy
ZWZlcmVuY2UsIGFkZHJlc3M6IDAwMDAwMDAwMDAwMDAwODgKICBSSVA6IDAwMTA6a2ZkX2lvY3Rs
X21hcF9tZW1vcnlfdG9fZ3B1KzB4Mjg2LzB4MzcwIFthbWRncHVdCgpGYWlsIGJvdGggY2FsbHMg
d2l0aCAtRU5PREVWIHdoZW4gYSBkZXZpY2UgaW4gdGhlIGFycmF5IGhhcyBubyBWTSwgaW4KdGhl
IGxvb3AgdGhhdCBhbHJlYWR5IGxvb2tzIHVwIGV2ZXJ5IElELCBiZWZvcmUgdGhlIGVudHJpZXMg
YmVsb3cKbl9zdWNjZXNzIGFyZSBza2lwcGVkLiBUaGF0IGlzIHdoYXQgTUFQIGFscmVhZHkgcmV0
dXJucyBmb3Igc3VjaCBhCmRldmljZSBhdCBvciBhZnRlciBuX3N1Y2Nlc3MsIHNvIGJvdGggaW9j
dGxzIG5vdyByZXBvcnQgaXQgdGhlIHNhbWUgd2F5CndoZXJldmVyIGl0IGlzIGluIHRoZSBhcnJh
eS4KCkZpeGVzOiA1ZWM3ZTAyODU0YjMgKCJkcm0vYW1ka2ZkOiBBZGQgaW9jdGxzIGZvciBHUFVW
TSBtZW1vcnkgbWFuYWdlbWVudCIpCkZpeGVzOiBiZmZhOTFkYWRmNTkgKCJkcm0vYW1ka2ZkOiBz
dGFydCB1c2luZyB0bGJfc2VxIGZyb20gdGhlIFZNIHN1YnN5c3RlbSIpCkNvLWRldmVsb3BlZC1i
eTogU2FpIEFua2l0aCBBdmVyaW5lbmkgPFNhaUFua2l0aC5BdmVyaW5lbmlAYW1kLmNvbT4KU2ln
bmVkLW9mZi1ieTogU2FpIEFua2l0aCBBdmVyaW5lbmkgPFNhaUFua2l0aC5BdmVyaW5lbmlAYW1k
LmNvbT4KU2lnbmVkLW9mZi1ieTogUHJhbmVldGggVmFsbGVtIDxwcmFuZWV0aC52YWxsZW1AYW1k
LmNvbT4KLS0tCiBkcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGtmZC9rZmRfY2hhcmRldi5jIHwgMTQg
KysrKysrKysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCAxNCBpbnNlcnRpb25zKCspCgpkaWZmIC0t
Z2l0IGEvZHJpdmVycy9ncHUvZHJtL2FtZC9hbWRrZmQva2ZkX2NoYXJkZXYuYyBiL2RyaXZlcnMv
Z3B1L2RybS9hbWQvYW1ka2ZkL2tmZF9jaGFyZGV2LmMKaW5kZXggZmJkMjBiOWZlMjFmLi5jYmFm
N2NmZjY2ZWIgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvZ3B1L2RybS9hbWQvYW1ka2ZkL2tmZF9jaGFy
ZGV2LmMKKysrIGIvZHJpdmVycy9ncHUvZHJtL2FtZC9hbWRrZmQva2ZkX2NoYXJkZXYuYwpAQCAt
MTM4Nyw2ICsxMzg3LDEzIEBAIHN0YXRpYyBpbnQga2ZkX2lvY3RsX21hcF9tZW1vcnlfdG9fZ3B1
KHN0cnVjdCBmaWxlICpmaWxlcCwKIAkJCWVyciA9IC1FSU5WQUw7CiAJCQlnb3RvIGdldF9tZW1f
b2JqX2Zyb21faGFuZGxlX2ZhaWxlZDsKIAkJfQorCQkvKiBUaGUgVExCIGZsdXNoIGJlbG93IHVz
ZXMgdGhlIFZNIG9mIGV2ZXJ5IGRldmljZSAqLworCQlpZiAoIXBlZXJfcGRkLT5kcm1fcHJpdikg
eworCQkJcHJfZGVidWcoIkdQVSAweCV4IGhhcyBubyBWTSBhY3F1aXJlZFxuIiwKKwkJCQkgZGV2
aWNlc19hcnJbaV0pOworCQkJZXJyID0gLUVOT0RFVjsKKwkJCWdvdG8gZ2V0X21lbV9vYmpfZnJv
bV9oYW5kbGVfZmFpbGVkOworCQl9CiAJCS8qCiAJCSAqIFRoZSBUTEIgZmx1c2ggYmVsb3cgd2Fs
a3MgdGhlIHdob2xlIGFycmF5LCBzbyBldmVyeSBJRCBpcwogCQkgKiBjaGVja2VkLiBUaGUgZmly
c3Qgbl9zdWNjZXNzIHdlcmUgbWFwcGVkIGJ5IGFuIGVhcmxpZXIgY2FsbC4KQEAgLTE0OTMsNiAr
MTUwMCwxMyBAQCBzdGF0aWMgaW50IGtmZF9pb2N0bF91bm1hcF9tZW1vcnlfZnJvbV9ncHUoc3Ry
dWN0IGZpbGUgKmZpbGVwLAogCQkJZXJyID0gLUVJTlZBTDsKIAkJCWdvdG8gZ2V0X21lbV9vYmpf
ZnJvbV9oYW5kbGVfZmFpbGVkOwogCQl9CisJCS8qIFRoZSBmbHVzaCBsb29wIGJlbG93IHVzZXMg
dGhlIFZNIG9mIGV2ZXJ5IGRldmljZSAqLworCQlpZiAoIXBlZXJfcGRkLT5kcm1fcHJpdikgewor
CQkJcHJfZGVidWcoIkdQVSAweCV4IGhhcyBubyBWTSBhY3F1aXJlZFxuIiwKKwkJCQkgZGV2aWNl
c19hcnJbaV0pOworCQkJZXJyID0gLUVOT0RFVjsKKwkJCWdvdG8gZ2V0X21lbV9vYmpfZnJvbV9o
YW5kbGVfZmFpbGVkOworCQl9CiAJCS8qCiAJCSAqIFRoZSBUTEIgZmx1c2ggYmVsb3cgd2Fsa3Mg
dGhlIHdob2xlIGFycmF5LCBzbyBldmVyeSBJRCBpcwogCQkgKiBjaGVja2VkLiBUaGUgZmlyc3Qg
bl9zdWNjZXNzIHdlcmUgdW5tYXBwZWQgYnkgYW4gZWFybGllcgotLSAKMi40My4wCgo=
