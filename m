Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B83F8606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 15:43:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JuThwv2w
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5792110FA3B;
	Tue,  1 Dec 2026 15:42:56 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010062.outbound.protection.outlook.com
 [52.101.193.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3B8AB10FA1C
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 15:41:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KnQcD0MGIbL5P4SUhP5BcNxORbobSntRLNV/a+tViwh9dntBskhcdUzqT64FiOQC+RAGFYVLUaQ/erCo7reqxq00X1M169QYlp9W8xTxu+Qwf4arXBGxuyWWaIkUtnoTn4XKDZer6Q5hoM+5tI9mt5HgpfFIDIXH3np9K1BwHG7DJ1grQ7OmXjK5KRNYzO2tZ3AwxDe5+HYzc4TtdVSMkqFiuYDwA5pZxuNIRCqXfrBIP5kt6GFGCCJ9+ZG8VHLh0LlnNRK5V+k9MnJOoHRyvFbGpyMk86HSh94kmmPe3BHxNswTSgdRzgvbHwAmOBr0rLwXxFIrbCbVCuWGZpqqeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ctu/td6CODN+VbvHKZzwKGN2pbNZTjq6x3dbP2FiLwo=;
 b=YeAJoYSx0XoE5YWqAdT6humBulzOSHtxQUuxINr70vwPwXVXQObBqz9Q99xXNkx6RPgMJQJg974Ugjs5G3w4rv6eu8y4ldYGyrI97kLTV9HYBGfVvGCylGwrwL+COtai42tnaBmFmFDZA7des/h4LtQANH0B/lQ73OpcGH4s74HjhMccmwIJ5O3HGollC50/bJ/SD6sTjz17ZRFTVF9dJKLspyClX3nH3j7rO1kQYSB2p6omkf9CniknM5ser9ca6QprJ1ejKK2eRLgq7L/Qdx+Y18HAotGuZ3ih8xGW0lgfESIoI2l3sw69zJVyqbkfUn4OjLHYIzylZd4u0jAeyw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ctu/td6CODN+VbvHKZzwKGN2pbNZTjq6x3dbP2FiLwo=;
 b=JuThwv2wAaa7daVPuAYEZGdCsyT/nIrRh4T6qs2IHVdmTbdqTBINOf6vSZYwEsXKyNOiExUZZKsEQOt+Nm64WCW+xUXw779kQDdfmoZOHsCSWJWRaT5maeuzQK42MpW2zZA+pX68Qds6A/FZ6NjeIlDf0ekai4r8/YdJgC3jFm8=
Received: from PHXPR12MB999256.namprd12.prod.outlook.com
 (2603:10b6:510:3ca::15) by SA1PR12MB8141.namprd12.prod.outlook.com
 (2603:10b6:806:339::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 15:41:44 +0000
Received: from PHXPR12MB999256.namprd12.prod.outlook.com
 ([fe80::9cc3:e12c:d992:4ce4]) by PHXPR12MB999256.namprd12.prod.outlook.com
 ([fe80::9cc3:e12c:d992:4ce4%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 15:41:44 +0000
From: "Joshi, Mukul" <Mukul.Joshi@amd.com>
To: "Lazar, Lijo" <Lijo.Lazar@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
CC: "Kuehling, Felix" <Felix.Kuehling@amd.com>, "Kasiviswanathan, Harish"
 <Harish.Kasiviswanathan@amd.com>, "Yang, Philip" <Philip.Yang@amd.com>,
 Sashiko-bot <sashiko-bot@kernel.org>
Subject: RE: [PATCHv3] drm/amdgpu: reject errored peers in UALink local vPod
 integrity check
Thread-Topic: [PATCHv3] drm/amdgpu: reject errored peers in UALink local vPod
 integrity check
Thread-Index: AQHdgQwQvqylOcCmkkSXJB8gjqt5V7dHhGkAgAC7+ECAAAxNAIAABV/A
Date: Tue, 1 Dec 2026 15:41:44 +0000
Message-ID: <PHXPR12MB999256F5C415BE96832A315867EE4D2@PHXPR12MB999256.namprd12.prod.outlook.com>
References: <20261130204733.533769-1-mukul.joshi@amd.com>
 <a3d5651d-e516-4632-af07-8ae7a6a4a81a@amd.com>
 <PHXPR12MB9992563F038D52B99A4B0FC13CEE4D2@PHXPR12MB999256.namprd12.prod.outlook.com>
 <1869e2d6-2af2-45dc-b67d-6994604587f1@amd.com>
In-Reply-To: <1869e2d6-2af2-45dc-b67d-6994604587f1@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-01T15:38:55.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PHXPR12MB999256:EE_|SA1PR12MB8141:EE_
x-ms-office365-filtering-correlation-id: efe6cd8a-2260-4c83-1a9a-08df4fc19a4a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|38070700021|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021123027099003|261022105027099003|261021121427099003|261022075727099003|261009223027099003|18002099003|22082099003|11063799006|4143699003|6133799003;
x-microsoft-antispam-message-info: 4n2Nd6P+PZb7gBj4TjIM1r6FRPLHkej48aET+kcEHNB7HDvwqU0KOinJ+/BWprwFwnO/JoONs0TNS0eYk4EHuh8azwbM8gIYOJzerJHJSs/dyIMWe9blm5ee2q7CLmHRTOC6HUUOqGPnEv9iuwUFUynLjGRVSsu0H17NsNExgHC3WBwYCR8sFhh7eldSqc3qpq4zWpD7VeTi+SUlWaSHwJjc9YGI2sIfjwfRg4eUtrtlv4MUT8zNmPzeQnYHdFzbD1V2l972+xdCoc66jyuUH+VKUNB5rycLFmAAvAfgVDIUElOu0CNQ0mLhJU5nXFmJqb2Vtl5IOveqmkhZdOnWlLkGeZTOzAdtpF0HwiQH0uxp6P8on2BU3COaKB/6PZSJeVikBfgfXDAOKwuI008ZlsSugWhjilaGf1+cS5o98AjwKxVRjFkumP3WLfWGopZlO/YEXxNIDwj7RRPqG6ajZl0Lgv1K/EQnvrwXVt3xZv1y+1mt5sTlSnh7LTmWP2gBpLKhj9IauIlaMDGM93OIRQxjqO+0S/OZCsAHx6JtE/dK4H+PjA0axuvC9FmW6kYAQd937zcTx87R9FibsZNZRwT+AMYNlSaMu9KG6I4YJuWHWGBsm0d5lcL21q4tauLdRCIdleGzEKVHuPHvxVQhn4Sze+Qi/sgFidIAQB0MMWlEC+BGSydqfP/ksMrzPPyjaicJ/WBAQnKClB5Dfx2nkpPY+N2mxJC7CAo56UP9YwQ=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PHXPR12MB999256.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(38070700021)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021123027099003)(261022105027099003)(261021121427099003)(261022075727099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?dEJ3OGtkaFQ3OGpZWGhPaHcvdGh3TFlMdXNWQUc0Si91aG5uZktTMytpeHA1?=
 =?utf-8?B?WC91QlZEUmxYdWRieXVzdFphZHJSVFpWZU9HT2ZESHJ1ays1Qm9Sc081Qmox?=
 =?utf-8?B?R2h6bWNaWGZINVpoTHZkdnB0RFoxU3Zua3RYSGdYVWoxWnJqdzgzMUd5SlBN?=
 =?utf-8?B?K0d2WW13aktNZ2JhVkpFK2RyOEI2eFdEeXJXeld6ejh3Tjl1WW1neXJEb3lH?=
 =?utf-8?B?WFM0ald5Z3ZSNHVtWW91KzBjbWZvQ1hlMnJCUWJ2M2hrUVUza2x3M1FWcFd4?=
 =?utf-8?B?Sk5VV2pWb0xYMzFnRUtBYnN6THNTS1FwNjVqMlNqcVhYNXVES3FxUzd3dm9h?=
 =?utf-8?B?WFVHdkRGSTRmNFVIVXBvcnl6VzF4aEJkSnBvOGUwQlpNU3VyaDRFR0dvYldY?=
 =?utf-8?B?SFpYYWM5Qnl2cTZnYUFzVGF0c2twRnVGWjA4SXVjUXlzZ3M1ZS8yTkM4YTJK?=
 =?utf-8?B?ZVNIblNaVEQ1amlScUt5WmFqd1ZpT1Y0ZFpxOUJpeG5Zbkk5WGYyV1lHS29h?=
 =?utf-8?B?RjJCa1lpRG9uSHg5amg3V3MwMndWVERXOGxGbFIyWXQ3SXYyR3IxYktMb1hv?=
 =?utf-8?B?WlpJbjhkMGdUd0lmMElHMHBzc2Z0U2VlUXlQak5GMkc3N01ZcVNjWlpMdnZy?=
 =?utf-8?B?TzhkVGxBMm1STnJRTzlDdVBVUmZhQWJKSlhKVGZSUWNuem9nNVNzM0Y5Zk9r?=
 =?utf-8?B?QTJBdUhEVzNKVU9WVmdzREdOdzB1OUVhVFg0b1BzVEVQNk05Y0NFVHBPa05n?=
 =?utf-8?B?cWRuejBCN1NXWS84UXM2V1QzM3I5ZGdKVjZnVE8yMWpJeko0RFhpMGRaZTB1?=
 =?utf-8?B?QzRDbFJLNkRHQ3NCcTQ0NmxOQU16UXF5dnZlUCttOS9yc0FOamZMejAzRGRJ?=
 =?utf-8?B?Y0lOZnh0UW9zNmlGRHp4UXJWRmo2RDhxZEhKYWYwZVFlejNXVkZUWER4Sjcy?=
 =?utf-8?B?THJGWjVEaVlTQXlEUytFdFdxSkdBVmZGQ0NSVkpUNm9NS2ZSWEhIeGF0azNp?=
 =?utf-8?B?dHdFN3BIdzVhYzdjQXgrSkhwZ1NTaXhQSml6aVZsRUNwTnBFN05MRFdNZHVZ?=
 =?utf-8?B?bVZIRDg5N2RPVUZMeFpDUXpxeUdOdy9iMFVXSGl2OXdCL0J5YnZSdTY5Rk03?=
 =?utf-8?B?aWw5UW5Da2I2ZUdLNW5ncVVnWDloZEk4NWJCc1BKbGZrK3RxN3FXSDcwWHJH?=
 =?utf-8?B?ZnYwbVQ4STYzOTM1bDhxTTRUdkwxVlpBVGR2Vmd6eWl5N3RpalBXcVN5Wm1j?=
 =?utf-8?B?Ym9VQjR3UnBuVjhnSVQxVWpQdkpuekM3dDdMSE5VRnFoY0tUNjZacklERG94?=
 =?utf-8?B?VUt5Wm96RDc5ZmZNZlU0K1RrVTdHZlFUTFFBR21JcWRBWUoyK21tVDRBMFZV?=
 =?utf-8?B?YVlOTWdFbUxQbWhvZENHZ0oxTnVBcFNKNnk3eGZneEJKZXlweExiMy9lNThU?=
 =?utf-8?B?bloxMXloeGQzQ2Q0TjAvbnZpNVpMU21XN1J2RWlLS0V4YUphWjErVFJTTHk0?=
 =?utf-8?B?U3YxQ0dBdUx2WE5EdHNYdGtiMVV6S1ZWRUdLYnlOaUhZOVhEUE1IMzJzYzZz?=
 =?utf-8?B?UjR5YU90VlJRWXV3VVo4TSs2QmRNblk0TVhHY0J3Wm9uZHM1d1Y3VDZGOXhv?=
 =?utf-8?B?ZkhwS0NBL0JFNWZVeUI1bmZyZXFLOXVvVlkxQjJSaU1CK2RYcGpPTjlLRG9H?=
 =?utf-8?B?ZDJ5RUJhb3dUVVZQZWRBS1g0VzFmbjk2dU1IYWZNN1N1Rms0RzJ4SWt2RXJZ?=
 =?utf-8?B?Z3MyYzI5NlRJMjZNZE1OYkdSZzZDa21xZUtIeFQ1cFI1MDlPNXYyY2JZRTJ4?=
 =?utf-8?B?VVdtQzdGVXVVUWdZbC9lSVRnOVVhZDNBaWx2SW9OU0tnSE5tek5nYllJdmYv?=
 =?utf-8?B?NlpheHBQZFBKaTRwUEM5d2RZTzJ6UnN1ais0dk92NnF0NXA2MHdYdTlKeGtH?=
 =?utf-8?B?MHRjRGFnSDdSczJuL0xzV3VpWGFpTEZzWS93M1FlWU5QSFJQdFUzRU1xWXZ1?=
 =?utf-8?B?d1V1U3RERWRLZ3hLUXVUN1ptUzdldGNnV3lRd3p6NjhjKzdGcEVLZ0pCN0lM?=
 =?utf-8?B?TCtieDZpaGcxa2k1cDQ4RG9iOVMyVjR4VUpZM2kzZWZCSDRCV3pTQlorOXov?=
 =?utf-8?B?T1RtWHVvcEtGZmRPdHh3Ykc3TXlhTlErYlpia0g2cWQxTFhnbWd0RXFjWldW?=
 =?utf-8?B?Nm9FTmxwZ1ZscGYwZzVGZUdlU1JHbk9HVUtBZzhrZUxLSFlFNXpST3dqM3Ji?=
 =?utf-8?B?MGl4SXJMTjRjTDVkdGE5QzBFcThRd2d0eHlwdzlvK0JBa3ltSmt2SlBqbEFY?=
 =?utf-8?Q?CPtSJ5e2TM+Rhr5NQW?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PHXPR12MB999256.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: efe6cd8a-2260-4c83-1a9a-08df4fc19a4a
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 15:41:44.5504 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: SIJwym88fb1+RQaV+AJpM5pIj2wujOvuQTdRhqSoYBW2y8NLa3v4MkG7tZibb/KVGekLe1Z33rjBr8SQ2Eztow==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8141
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QU1EIEdlbmVyYWwNCg0KPiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBMYXph
ciwgTGlqbyA8TGlqby5MYXphckBhbWQuY29tPg0KPiBTZW50OiBUdWVzZGF5LCBEZWNlbWJlciAx
LCAyMDI2IDEwOjIwIEFNDQo+IFRvOiBKb3NoaSwgTXVrdWwgPE11a3VsLkpvc2hpQGFtZC5jb20+
OyBhbWQtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZw0KPiBDYzogS3VlaGxpbmcsIEZlbGl4IDxG
ZWxpeC5LdWVobGluZ0BhbWQuY29tPjsgS2FzaXZpc3dhbmF0aGFuLCBIYXJpc2gNCj4gPEhhcmlz
aC5LYXNpdmlzd2FuYXRoYW5AYW1kLmNvbT47IFlhbmcsIFBoaWxpcCA8UGhpbGlwLllhbmdAYW1k
LmNvbT47DQo+IFNhc2hpa28tYm90IDxzYXNoaWtvLWJvdEBrZXJuZWwub3JnPg0KPiBTdWJqZWN0
OiBSZTogW1BBVENIdjNdIGRybS9hbWRncHU6IHJlamVjdCBlcnJvcmVkIHBlZXJzIGluIFVBTGlu
ayBsb2NhbCB2UG9kDQo+IGludGVncml0eSBjaGVjaw0KPg0KPg0KPg0KPiBPbiAwMS1EZWMtMjYg
ODo0MCBQTSwgSm9zaGksIE11a3VsIHdyb3RlOg0KPiA+IEFNRCBHZW5lcmFsDQo+ID4NCj4gPj4g
LS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gPj4gRnJvbTogTGF6YXIsIExpam8gPExpam8u
TGF6YXJAYW1kLmNvbT4NCj4gPj4gU2VudDogTW9uZGF5LCBOb3ZlbWJlciAzMCwgMjAyNiAxMDoy
MyBQTQ0KPiA+PiBUbzogSm9zaGksIE11a3VsIDxNdWt1bC5Kb3NoaUBhbWQuY29tPjsgYW1kLWdm
eEBsaXN0cy5mcmVlZGVza3RvcC5vcmcNCj4gPj4gQ2M6IEt1ZWhsaW5nLCBGZWxpeCA8RmVsaXgu
S3VlaGxpbmdAYW1kLmNvbT47IEthc2l2aXN3YW5hdGhhbiwgSGFyaXNoDQo+ID4+IDxIYXJpc2gu
S2FzaXZpc3dhbmF0aGFuQGFtZC5jb20+OyBZYW5nLCBQaGlsaXANCj4gPFBoaWxpcC5ZYW5nQGFt
ZC5jb20+Ow0KPiA+PiBTYXNoaWtvLWJvdCA8c2FzaGlrby1ib3RAa2VybmVsLm9yZz4NCj4gPj4g
U3ViamVjdDogUmU6IFtQQVRDSHYzXSBkcm0vYW1kZ3B1OiByZWplY3QgZXJyb3JlZCBwZWVycyBp
biBVQUxpbmsNCj4gPj4gbG9jYWwgdlBvZCBpbnRlZ3JpdHkgY2hlY2sNCj4gPj4NCj4gPj4NCj4g
Pj4NCj4gPj4gT24gMDEtRGVjLTI2IDI6MTMgQU0sIE11a3VsIEpvc2hpIHdyb3RlOg0KPiA+Pj4g
QU1ER1BVX1VBTElOS19BQ0NFTF9TVEFURV9FUlJPUiBzb3J0cyBhYm92ZSBldmVyeSBjb25maWd1
cmVkDQo+IHN0YXRlLA0KPiA+PiBzbw0KPiA+Pj4gYSBsb2NhbCBwZWVyIGluIHRoZSBlcnJvciBz
dGF0ZSBwYXNzZXMgYm90aCB0aGUgInBQb2QgY29uZmlndXJlZCINCj4gPj4+IGFuZCAidlBvZCBj
b25maWd1cmVkIiBjaGVja3MgaW4gX19jaGVja19sb2NhbF92cG9kX2ludGVncml0eSgpIGFuZA0K
PiA+Pj4gaXMgdHJlYXRlZCBhcyBhIGhlYWx0aHkgdlBvZCBtZW1iZXIuIFRoZSBsb2NhbCB2UG9k
IGlzIHRoZW4NCj4gPj4+IGFjdGl2YXRlZCBhcm91bmQgYW4gYWNjZWxlcmF0b3IgdGhhdCBjYW5u
b3QgcGFydGljaXBhdGUuDQo+ID4+Pg0KPiA+Pj4gVGhlIGVycm9yIHN0YXRlIGlzIGFsc28gZW50
ZXJlZCB3aGVuIF9fY2hlY2tfcHBvZF9pbmZvKCkgZmFpbHMgb24gYQ0KPiA+Pj4gY29uZmlndXJh
dGlvbiB0aGF0IGFscmVhZHkgaW5jbHVkZXMgdlBvZCBpbmZvcm1hdGlvbi4gU3VjaCBhIHBlZXIN
Cj4gPj4+IG5ldmVyIHJlYWNoZXMgUFBPRF9DT05GSUdVUkVELCBhbmQgaXRzIGFjY2VsX2lkIGlz
IHVudmFsaWRhdGVkDQo+ID4+PiBmaXJtd2FyZSBkYXRhIHRoYXQgaXMgdXNlZCB0byBpbmRleCB2
cG9kLmFjdGl2ZV9hY2NlbF9iaXRzIHdpdGhvdXQgYQ0KPiA+Pj4gYm91bmRzIGNoZWNrLg0KPiA+
Pj4NCj4gPj4+IENoZWNrIGZvciB0aGUgZXJyb3Igc3RhdGUgZmlyc3QsIGJlZm9yZSBhbnkgb3Ro
ZXIgc3RhdGUgY2hlY2suIEZhaWwNCj4gPj4+IHRoZSBpbnRlZ3JpdHkgY2hlY2sgaWYgdGhlIGVy
cm9yZWQgcGVlciBpcyBhIG1lbWJlciBvZiB0aGlzIHZQb2QsDQo+ID4+PiBhbmQgc2tpcCBpdCBv
dGhlcndpc2UuIElmIGl0cyBhY2NlbF9pZCBpcyBvdXQgb2YgcmFuZ2UsIGl0cw0KPiA+Pj4gbWVt
YmVyc2hpcCBjYW5ub3QgYmUgZGV0ZXJtaW5lZCwgc28gdHJlYXQgaXQgYXMgYSBtZW1iZXIgYW5k
IGZhaWwNCj4gPj4+IHRoZSBjaGVjayByYXRoZXIgdGhhbiByaXNrIGFjdGl2YXRpbmcgdGhlIHZQ
b2Qgd2l0aG91dCBpdC4NCj4gPj4+DQo+ID4+PiBGaXhlczogNDQ4YTM1MTU4YmVlICgiZHJtL2Ft
ZGdwdTogQXNzaWduIGFjY2VsIHN0YXRlIGJhc2VkIG9uIEFTUA0KPiA+Pj4gY29uZmlnIikNCj4g
Pj4+IFJlcG9ydGVkLWJ5OiBTYXNoaWtvLWJvdCA8c2FzaGlrby1ib3RAa2VybmVsLm9yZz4NCj4g
Pj4+IFNpZ25lZC1vZmYtYnk6IE11a3VsIEpvc2hpIDxtdWt1bC5qb3NoaUBhbWQuY29tPg0KPiA+
Pj4gLS0tDQo+ID4+PiB2MS0+djI6DQo+ID4+PiAtIEVuc3VyZSBpbnZhbGlkIGFjY2VsX2lkIHBl
ZXIgZmFpbCBWUE9EIGFjdGl2YXRpb24uDQo+ID4+Pg0KPiA+Pj4gdjItPnYzOg0KPiA+Pj4gLSBD
aGVjayBlcnJvciBzdGF0ZSBiZWZvcmUgUFBPRF9DT05GSUdVUkVEIGNoZWNrLg0KPiA+Pj4NCj4g
Pj4+ICAgIGRyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1L2FtZGdwdV91YWxpbmsuYyB8IDE5DQo+
ID4+ICsrKysrKysrKysrKysrKystLS0NCj4gPj4+ICAgIDEgZmlsZSBjaGFuZ2VkLCAxNiBpbnNl
cnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQ0KPiA+Pj4NCj4gPj4+IGRpZmYgLS1naXQgYS9kcml2
ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9hbWRncHVfdWFsaW5rLmMNCj4gPj4+IGIvZHJpdmVycy9n
cHUvZHJtL2FtZC9hbWRncHUvYW1kZ3B1X3VhbGluay5jDQo+ID4+PiBpbmRleCAwOTgyZDg0NTVi
MGMuLjZkNjc1YzMxODk1MiAxMDA2NDQNCj4gPj4+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9hbWQv
YW1kZ3B1L2FtZGdwdV91YWxpbmsuYw0KPiA+Pj4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2FtZC9h
bWRncHUvYW1kZ3B1X3VhbGluay5jDQo+ID4+PiBAQCAtMTE2OSwxNyArMTE2OSwzMCBAQCBzdGF0
aWMgaW50DQo+ID4+PiBfX2NoZWNrX2xvY2FsX3Zwb2RfaW50ZWdyaXR5KHN0cnVjdA0KPiA+PiBh
bWRncHVfZGV2aWNlICphZGV2KQ0KPiA+Pj4gICAgICAgICAgICAgICAgICAgICAgY29udGludWU7
DQo+ID4+Pg0KPiA+Pj4gICAgICAgICAgICAgIHBlZXJfaW5mbyA9IHBlZXJfYWRldi0+dWFsaW5r
LmluZm87DQo+ID4+PiArICAgICAgICAgICBhY2NlbF9pZCA9IHBlZXJfaW5mby0+cHBvZC5hY2Nl
bF9pZDsNCj4gPj4+ICsgICAgICAgICAgIC8qIEFuIGVycm9yZWQgcGVlcidzIGFjY2VsX2lkIG1h
eSBoYXZlIGZhaWxlZCB2YWxpZGF0aW9uLCBpbg0KPiA+Pj4gKyAgICAgICAgICAgICogd2hpY2gg
Y2FzZSBpdHMgdlBvZCBtZW1iZXJzaGlwIGlzIHVua25vd246IHRyZWF0IGl0IGFzIGENCj4gPj4+
ICsgICAgICAgICAgICAqIG1lbWJlci4NCj4gPj4+ICsgICAgICAgICAgICAqLw0KPiA+Pj4gKyAg
ICAgICAgICAgaWYgKHBlZXJfaW5mby0+YWNjZWxfc3RhdGUgPT0NCj4gPj4gQU1ER1BVX1VBTElO
S19BQ0NFTF9TVEFURV9FUlJPUikgew0KPiA+Pg0KPiA+PiBJIGRvbid0IHRoaW5rIGFueXRoaW5n
IGNhbiBiZSBpbmZlcnJlZCBmcm9tIGFuIGFjY2VsIGlkIGluIGVycm9yIHN0YXRlLg0KPiA+PiBJ
dCBjb3VsZCBiZSBwYXJ0IG9mIGEgZGlmZmVyZW50IHZwb2QgYWx0b2dldGhlci4gSXQncyBiZXR0
ZXIgdG8ganVzdCBza2lwIGl0Lg0KPiA+Pg0KPiA+IEkgd291bGQgcHJlZmVyIHRvIGxldCB0aGUg
YWRtaW5pc3RyYXRvcnMga25vdyB0aGF0IHRoZXJlIGlzIHNvbWV0aGluZw0KPiA+IHdyb25nIGlu
IHlvdXIgY29uZmlnIHJhdGhlciB0aGFuIHNpbGVudGx5IGlnbm9yZS9za2lwIHRoYXQgQWNjZWxl
cmF0b3IuDQo+ID4gVW5mb3J0dW5hdGVseSwgZmFpbGluZyB0aGUgVlBPRCBjb25maWcgd2l0aCBh
biBlcnJvcmVkIGFjY2VsZXJhdG9yIGlzDQo+ID4gdGhlIGNsZWFuZXN0IHdheSB0byBsZXQgYWRt
aW5pc3RyYXRvciBrbm93IHRoYXQgc29tZXRoaW5nIGlzIHdyb25nIGluIHRoZQ0KPiBjb25maWd1
cmF0aW9uLg0KPiA+DQo+ID4gSSBhZ3JlZSB0aGF0IGlmIGFjY2VsX2lkID4gPSAyNTYgd291bGQg
ZmFpbCB0aGUgVlBPRCBjb25maWcgZm9yIGFub3RoZXIgVlBPRA0KPiBidXQgSSBkb24ndCBzZWUg
aG93IHRvIGF2b2lkIHRoYXQuDQo+ID4NCj4NCj4gVGhlIG5vdGlmaWNhdGlvbiBpcyBhbHJlYWR5
IHRoZXJlIHdoZW4gYW4gYWNjZWxlcmF0b3IgaXMgcHV0IHRvIGVycm9yIHN0YXRlLg0KPg0KSXRz
IGp1c3QgYSBub3RpZmljYXRpb24gd2hpY2ggY2FuIGJlIG1pc3NlZC4gQW4gYWNjZWxlcmF0b3Ig
c3RhdGUgbm90IGluIFJFQURZDQpjYW5ub3QgYmUgbWlzc2VkIGJlY2F1c2UgaXQgd291bGRuJ3Qg
bGV0IGEgd29ya2xvYWQgcnVuLg0KRnJvbSBhbiBhZG1pbmlzdHJhdG9yIHBvaW50IG9mIHZpZXcs
IHNpbGVudCBpZ25vcmUgaXMgbm90IHByZWZlcmFibGUuDQoNClJlZ2FyZHMsDQpNdWt1bA0KDQo+
IFRoYW5rcywNCj4gTGlqbw0KPg0KPg0KPiA+IFJlZ2FyZHMsDQo+ID4gTXVrdWwNCj4gPg0KPiA+
DQo+ID4+IFRoYW5rcywNCj4gPj4gTGlqbw0KPiA+Pg0KPiA+Pj4gKyAgICAgICAgICAgICAgICAg
ICBpZiAoYWNjZWxfaWQgPj0gQU1ER1BVX1VBTElOS19BQ0NFTF9NQVggfHwNCj4gPj4+ICsgICAg
ICAgICAgICAgICAgICAgICAgIHRlc3RfYml0KGFjY2VsX2lkLCBpbmZvLT52cG9kLmFjdGl2ZV9h
Y2NlbF9iaXRzKSkgew0KPiA+Pj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgIGRldl93YXJu
KGFkZXYtPmRldiwNCj4gPj4+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAi
VUFMSU5LOiBpbnRlZ3JpdHkgZmFpbDoNCj4gPj4+ICsgZXJyb3JlZCBwZWVyDQo+ID4+IGFjY2Vs
X2lkPSV1IGlzIG9yIG1heSBiZSBhIHZwb2QgbWVtYmVyXG4iLA0KPiA+Pj4gKyAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIGFjY2VsX2lkKTsNCj4gPj4+ICsgICAgICAgICAgICAg
ICAgICAgICAgICAgICByZXR1cm4gLUVJTlZBTDsNCj4gPj4+ICsgICAgICAgICAgICAgICAgICAg
fQ0KPiA+Pj4gKyAgICAgICAgICAgICAgICAgICBjb250aW51ZTsNCj4gPj4+ICsgICAgICAgICAg
IH0NCj4gPj4+ICAgICAgICAgICAgICAvKiBwZWVyIGRldmljZSBwcG9kIG5vdCBjb25maWd1cmVk
ICovDQo+ID4+PiAgICAgICAgICAgICAgaWYgKHBlZXJfaW5mby0+YWNjZWxfc3RhdGUgPA0KPiA+
Pj4gICAgICAgICAgICAgICAgICBBTURHUFVfVUFMSU5LX0FDQ0VMX1NUQVRFX1BQT0RfQ09ORklH
VVJFRCkgew0KPiA+Pj4gICAgICAgICAgICAgICAgICAgICAgZGV2X2luZm8oYWRldi0+ZGV2LA0K
PiA+Pj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIlVBTElOSzogaW50ZWdyaXR5IEVB
R0FJTjogcGVlcg0KPiA+Pj4gYWNjZWxfaWQ9JXUNCj4gPj4gbm90IHBwb2QtY29uZmlndXJlZCAo
YWNjZWxfc3RhdGU9JWQpXG4iLA0KPiA+Pj4gLSAgICAgICAgICAgICAgICAgICAgICAgICAgICBw
ZWVyX2luZm8tPnBwb2QuYWNjZWxfaWQsDQo+ID4+PiAtICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIHBlZXJfaW5mby0+YWNjZWxfc3RhdGUpOw0KPiA+Pj4gKyAgICAgICAgICAgICAgICAgICAg
ICAgICAgICBhY2NlbF9pZCwgcGVlcl9pbmZvLT5hY2NlbF9zdGF0ZSk7DQo+ID4+PiAgICAgICAg
ICAgICAgICAgICAgICByZXR1cm4gLUVBR0FJTjsNCj4gPj4+ICAgICAgICAgICAgICB9DQo+ID4+
Pg0KPiA+Pj4gLSAgICAgICAgICAgYWNjZWxfaWQgPSBwZWVyX2luZm8tPnBwb2QuYWNjZWxfaWQ7
DQo+ID4+PiAgICAgICAgICAgICAgaWYgKCF0ZXN0X2JpdChhY2NlbF9pZCwgaW5mby0+dnBvZC5h
Y3RpdmVfYWNjZWxfYml0cykpDQo+ID4+PiAgICAgICAgICAgICAgICAgICAgICBjb250aW51ZTsN
Cj4gPj4+ICAgICAgICAgICAgICAvKiBwZWVyIGRldmljZSB2cG9kIG5vdCBjb25maWd1cmVkICov
DQo+ID4NCg0K
