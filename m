Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F339606A31A
	for <amd-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 19:01:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1AEVb8CH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F92210F04C;
	Sat, 12 Dec 2026 19:01:22 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013022.outbound.protection.outlook.com
 [40.93.196.22])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E367010F048
 for <amd-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 19:01:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BsYKS/pfS0XjrbqbL7IA7TFoDXssjwNMTgUSwK3P6KMVoj70EkjbspnR4E7VsFKeVqjcbbR4mA6mvjCkq64dWwWI9f9KcrnnQ4s6kGSCwNDDPOsG4FRdLDbjbrxSRs3fNYdiZ8r1TDzT2khyDU1AYxyVtXAxPrMMA01Dsyl4T/ecjeEJIzmCcf/DaRN5WaAPer0oWMsFFo196G4xt/cfzC1dn8fsOnDh6Mabk1WxLl6DPMUxwLM7IN9XbZch6EDIeRnslsrTCbzdgrXdGZzXOeAWWgZW35pH7UjWINhldhbLQ3qCNeNS1mT82MBwLNkyhvjm67W3gUwZdruS9xBwqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iFO+2S0eHwxuq+yAJx8iCwFQcsNuTLeOS0bkrpMUe5I=;
 b=UKCsYpB380ISL9+Zv3FJd7yZLLVqEWdr3NdlgMUS+zikN2Is2PH6hr1CGMVHehFwylA7blX7j0S0k8ZI5DzUoT591nuA/f9UCGDhP2gZMVvsZlL6jfdxX3iixtHQSSPq62aeMfIdXZkqQWw3L0mo7N0IgGBcZ1H8QCN0L59VuuPWqrLKvFWaF30rK/AGMRELXppO8CTquWsEX93lJraDUPxgVDAyJ4Aoxns4+9eg/oPp9Stp6+XIZF61yb2qS/06DhVjCcly+JUYa1sqTlX5Np+3FeCe7ypxhGb5pNHMvaF41bgw51YkvXwOK6AnzzPU3Y6ak8/n8jgI+Sif8cYecQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iFO+2S0eHwxuq+yAJx8iCwFQcsNuTLeOS0bkrpMUe5I=;
 b=1AEVb8CHTLtnVqLxgos+vT02HRfHfDEFFJh9FF9rtDRXQeLxXuO5UTIJp7/NpY9NWjRaev6FXrpP1wF2RXY2dxnxTjdMTVkhNedkbhyGxyh/WrhVIiXIjA8+/TQJKH7W5g8CRp4DaoNFXLztUyUoVaK4q5kX3vfAnxqgO8FWDX0=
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
Subject: [PATCH 1/6] drm/amdkfd: check every device ID in the map and unmap
 ioctls
Thread-Topic: [PATCH 1/6] drm/amdkfd: check every device ID in the map and
 unmap ioctls
Thread-Index: AQHdimsj5Ja8czB2/k+QeusuW1wx5A==
Date: Sat, 12 Dec 2026 19:01:05 +0000
Message-ID: <c8af13f516ab7df079d106b6ebdcff49dd55717b.1797102002.git.praneeth.vallem@amd.com>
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
x-ms-office365-filtering-correlation-id: 6c7bc841-c95a-42ce-22c0-08df58824749
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|5023799004|261009223027099003|38070700021|22082099003|18002099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021135927099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info: bhZWyRkWhN5/9o6kiEzXUZiMH7B1ykoCRrr3ZeN8bV7EWhklv7VkTjuj/Tx+VDXUisTc5nxwIGOrx/hriJofbW5sF9TUf7a4B7lFQ0YuMPg2pNvIXLBIkxqL6AUvVNgyVYIXLFExBUUVrx5wsxTbXHGwk1Nw8lei56HdBSEuWtOjd+vdi5r/1RXfcdSeTqhCXW2QuX7FJkChfpsCihF5Gk690MoP84JTrLwMhqZydXxI1dSvcG1JoD1Qun1FS2BHSu1F/rL4Z9TAx75Sxk5ftwID/APNiCcI45d87mWBthEuqVxVBfvjjRCKgw6WBn+upKXve9juRvSsV1FJ08C9mQYHI8jFhF9mroFqna6uF/9a1plQyr9ysptmRb7g6VqC/WYToi424+LBK4RhjcRIjnQFy04psP8IbLHhsZ4q/4hDvxzslF6uJaaZe2VP2woAOlFD4tt3QMM3T+Nd1U6OY0f9efxJIFys4k2e0MXYAIDJwvcYuIujb0TTl2owWwA2a7oktQy3LNeS3KApQh/MivBz3jXEwjbMLHkMGvytQqFaXo0vogJZnKFYMUR3hgG2OvCyIk6ILAgchKnpUeU5Hq9808uUO9seB7YbyelSyGfidu9Yqv2sG+XvVANkWWfAwr7NfS0OyQMtmx+AIZfYaarlXZevu5YeDIjbO4MavWSxEO+1WZRA0yb5HUSLerYA7iqiqXpphtqts0NGKhC2Uqc2VQo1fL/j8c5tWf9wJPI=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(5023799004)(261009223027099003)(38070700021)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021135927099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MExSalg5N1U5cHVsQ0xwZ1d2aVNJVVRqbnBxL1ZwSzBHZ0R4SVpBTEJGelFt?=
 =?utf-8?B?bVBXY3JuT0xlRmFWSnRHSE5LYVVINHhpNjJmZkdCU2Q0bi9zekM3OEI3d1NC?=
 =?utf-8?B?eUVEOThXZ1VBMU8xaDA3UDFXZ3VNNUJ1ZTR4UytTa3l4c1RER3d5N3orUCta?=
 =?utf-8?B?ZU9MRlIyVmRGL3M5c1MrLzY3cDhXbndLZ2R4QVRFQSsrNk9IeDFTc1Q5T3B0?=
 =?utf-8?B?eW5HVllVWFVVK2EzM295MmVrY0daYXhHcnIzcFRpemZtWURLRjIvbXdhczNP?=
 =?utf-8?B?MldjN2ZGK0tmb2NsYU41UHZsS0FBQmMxc0ZqUFRodGk1OGVOU2dTN1g2dS85?=
 =?utf-8?B?bGZ4QU1GZ2IrdFJJSFM4ZkhIU0RyRG1pSmVtalBxaktYa09aRmxuYytvSWgy?=
 =?utf-8?B?Rk5TZHcxOURoekMwODNHdzJyaWlzdy9UcDUrdHlRK3YwTTJHV0ZQVjBOZHJT?=
 =?utf-8?B?RXhZR2M1dWNXTHE2ZUVWMzFkeHdxU2VvMUdENGZMTWRVblVOZFdnZ0tqNER6?=
 =?utf-8?B?c1pyc1IyMGEvQWpRcVp4Tk5tYXVBZGJreG5vSDBPd092UlRoQ3ZJSkhaRi96?=
 =?utf-8?B?cTN0U2o1RkN2UDlxSUVZSFZnS1N5VHk0WkRHRUtraXQ3VTRqQ0ZPMndHdG1S?=
 =?utf-8?B?UWRFUEg5eFBkQVhDSHc3blJHV204d3M3cjRiV2V4bXlsV1U1dU41aUcxSmcw?=
 =?utf-8?B?aiswRmw5ZU9uRzhMQUxtQ2VuVm8wemhqVnZRcWRaVlNSenNLc0tvSDhUb1lW?=
 =?utf-8?B?ZTV6MVBxZmkwbFVnQVZxUE82dHo2ZGI2eC9md3JsL051ZmlEQWFJR2tNSnRQ?=
 =?utf-8?B?b2VwM0pjcUxuaFE0UHZvSytzR0V2WXlRV3QyQUw5SzJoRXdMWWZaNjlCbVla?=
 =?utf-8?B?RXFOeHYydGVYdHYvMTZ3TG9QNVJDSVBvMm9xV1VCOW13WXAwcmNRUEQwMktD?=
 =?utf-8?B?cU43T0trSGRTbFR6WnRwbGFyTW5PYlM4a1FlTDR6UUtYUTA3WHhVNi80VUNB?=
 =?utf-8?B?QVQ4TE45MUZFUFFUVDl2ZnlqbThuaTZhemdQdHluazA3cmlSQWhtOS9yb3hP?=
 =?utf-8?B?M29xQk40UDZaOExPWlVUQ25YTCtYS2dmOHVST1V6NGxOcnllYmFjQmYyUyti?=
 =?utf-8?B?RjRRcHdTd2kwSEtDRDdoOHVRR2xXdkoyV01YTkY3dUV3L0pPRUxCT1VNQlZk?=
 =?utf-8?B?R0pzcm1VNDVWRGdaMGlaUVBlaWtzVVJrL29HV1BjVGMyOUpENkNwa3FISlMr?=
 =?utf-8?B?TTEzZmZ1VytUTEF0R2NXQzF2dHpGTUhLODRNSWkzdTQ0am1DTkJHN3RCcFUr?=
 =?utf-8?B?NU1jb2k0MkJya2tZMGVjTGNMd0dkSUt0Vi95aVFJaEtIbElmZU5SZkRTU29T?=
 =?utf-8?B?dkRDVW1UZDhqMVE1MlBydmozdUlEcERkTlBQMkUvOXhmWmhod1lWdlZMT0pw?=
 =?utf-8?B?VHNJYytiMURsWHhEazNmbExycjdEZ2tOK3NKemsxVjJlYldhL2V2ZE50Z1hn?=
 =?utf-8?B?bm5hRWpuOURqSTNlaFl5RjR3d1cvMFFqTmhGMmpWNlEzNHFaWUhScmphNEJQ?=
 =?utf-8?B?U3pjMGV1cWxXR1REOCtMbXVmdjU2VHVFOFdFZ0RaT2ZSR3YxdWJuS3lpQVQv?=
 =?utf-8?B?MzR1bjBnejZKNzQ2M0Q3VG1HbkZteTdQTC90cTNYcDVTS1FhRXFQdmRudjFU?=
 =?utf-8?B?S1p0QlVCUm9INXlXMHNHQ0RjdFViUncxZ0pzbmlEMFN2Q1FJbWgyV0FEemc0?=
 =?utf-8?B?Z2lqcmtiK2hPeE9mdkphUTZOYmUyNnhKMW9hK2xSK3RUQll2RFprMEFuWng4?=
 =?utf-8?B?VUc1aEh5K3p0dUhTRGsrREczaUtnNFJwZWtUYjVkc2JoMFZDQUt1MlJDbWh3?=
 =?utf-8?B?Zk01NVFyNDE0dnZWYUt0Vm5qdXdpUUxQdFNXRXlRSFJyZXNKdUFrVjZLcmpi?=
 =?utf-8?B?QXJnU3hXcy93UG1PQXllaENJNlNPYW9NQXRWbVU4Qy9tYVdCYnBRamtUekZG?=
 =?utf-8?B?WTJnY0tZdFVvL0lqY0dGNHhUWTJ0bWh3KzhpRWJuV0FkazZ5cCtMejNKNDVX?=
 =?utf-8?B?aXh2R0xRSDVoYnJ0MmlJNzVhbkRuVDVEWlJXTXUyMmcyS21ubWJRSkdMRHU5?=
 =?utf-8?B?WDg3emhVcGlKMXJObmtPOGtHTUw0RXhnQjlnZTRKZGJtZEFxcmM2SENwejUy?=
 =?utf-8?B?d0lOSjZZZGpIZ2RSTUhtYUFjcTVLMzlHS1BJK2tab0NGQSswY0VRVkd4QTdz?=
 =?utf-8?B?TlNIdG5Ra05WV082ZkxOR216Vm9hMlNiRVN2RnFZbVYxVEJnd1BZVE90Q25y?=
 =?utf-8?Q?YpzzIAbsmlmHTPvfar?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c7bc841-c95a-42ce-22c0-08df58824749
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Dec 2026 19:01:05.7178 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: giN9fkIHEq3c0F7l7BDwSs8CvTe7+ESrgnQ53gXqOpbfU/YSWwA/Dvfiaz6Zysrl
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

a2ZkX2lvY3RsX21hcF9tZW1vcnlfdG9fZ3B1KCkgYW5kIGtmZF9pb2N0bF91bm1hcF9tZW1vcnlf
ZnJvbV9ncHUoKSB0YWtlCmFuIGFycmF5IG9mIGRldmljZSBJRHMgYW5kIGFuIG5fc3VjY2VzcyBj
b3VudCwgc28gdGhhdCBhIGNhbGwgdGhhdCB3YXMKaW50ZXJydXB0ZWQgYWZ0ZXIgc29tZSBvZiB0
aGUgZGV2aWNlcyBjYW4gYmUgcmVzdGFydGVkLiBUaGUgbWFwL3VubWFwCmxvb3Agc3RhcnRzIGF0
IG5fc3VjY2VzcyBhbmQgaXMgdGhlIG9ubHkgcGxhY2UgdGhhdCBsb29rcyB0aGUgSURzIHVwLApi
dXQgdGhlIFRMQiBmbHVzaCBsb29wIGFmdGVyIGl0IHdhbGtzIHRoZSB3aG9sZSBhcnJheSBhbmQg
ZXhwZWN0cyBldmVyeQpJRCB0byByZXNvbHZlLiBXaXRoIG5fc3VjY2VzcyA9PSBuX2RldmljZXMg
dGhlIGZpcnN0IGxvb3AgZG9lcyBub3RoaW5nLAphbiB1bmtub3duIElEIGluIHRoZSBhcnJheSBy
ZWFjaGVzIFdBUk5fT05fT05DRSghcGVlcl9wZGQpIGluIHRoZSBmbHVzaApsb29wLCBhbmQgdGhl
IGlvY3RsIHJldHVybnMgMC4gQW55IHByb2Nlc3MgdGhhdCBjYW4gb3BlbiAvZGV2L2tmZCBjYW4g
ZG8KdGhpcywgYW5kIHdpdGggcGFuaWNfb25fd2Fybj0xIGl0IHRha2VzIHRoZSBtYWNoaW5lIGRv
d24uIEEgcmVwcm9kdWNlcgp0aGF0IGNhbGxzIE1BUCB3aXRoIGEgdmFsaWQgYnVmZmVyIGhhbmRs
ZSwgbl9kZXZpY2VzID0gbl9zdWNjZXNzID0gMiBhbmQKYW4gdW5rbm93biBkZXZpY2UgSUQgZ2l2
ZXM6CgogIFdBUk5JTkc6IGRyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1Ly4uL2FtZGtmZC9rZmRf
Y2hhcmRldi5jOjE0MjAKICAgICAgICAgICBhdCBrZmRfaW9jdGxfbWFwX21lbW9yeV90b19ncHUr
MHgzNDcvMHgzNTAgW2FtZGdwdV0KICBSSVA6IDAwMTA6a2ZkX2lvY3RsX21hcF9tZW1vcnlfdG9f
Z3B1KzB4MzQ3LzB4MzUwIFthbWRncHVdCiAgQ2FsbCBUcmFjZToKICAga2ZkX2lvY3RsKzB4NDcz
LzB4NGMwIFthbWRncHVdCiAgIF9feDY0X3N5c19pb2N0bCsweDkxLzB4ZTAKICAgZG9fc3lzY2Fs
bF82NCsweGY5LzB4NTQwCiAgIGVudHJ5X1NZU0NBTExfNjRfYWZ0ZXJfaHdmcmFtZSsweDc3LzB4
N2YKClVOTUFQIGhpdHMgdGhlIHNhbWUgV0FSTiBpbiBrZmRfaW9jdGxfdW5tYXBfbWVtb3J5X2Zy
b21fZ3B1KCkuCgpMb29rIHVwIGV2ZXJ5IElEIGluIHRoZSBtYXAvdW5tYXAgbG9vcCBhbmQgc2tp
cCBvbmx5IHRoZSBtYXAvdW5tYXAKaXRzZWxmIGZvciB0aGUgZmlyc3Qgbl9zdWNjZXNzIGVudHJp
ZXMuIEFuIHVua25vd24gSUQgYW55d2hlcmUgaW4gdGhlCmFycmF5IG5vdyBmYWlscyB0aGUgY2Fs
bCB3aXRoIC1FSU5WQUwsIGFzIGl0IGFscmVhZHkgZGlkIGF0IG9yIGFmdGVyCm5fc3VjY2Vzcywg
YW5kIHRoZSBmbHVzaCBsb29wIG9ubHkgc2VlcyBJRHMgdGhhdCByZXNvbHZlLgoKRml4ZXM6IDVl
YzdlMDI4NTRiMyAoImRybS9hbWRrZmQ6IEFkZCBpb2N0bHMgZm9yIEdQVVZNIG1lbW9yeSBtYW5h
Z2VtZW50IikKRml4ZXM6IDYyNjgwM2QxZjIxNyAoIlJldmVydCAiUmV2ZXJ0ICJkcm0vYW1ka2Zk
OiBBZGQgbWVtb3J5IHN5bmMgYmVmb3JlIFRMQiBmbHVzaCBvbiB1bm1hcCIiIikKQ28tZGV2ZWxv
cGVkLWJ5OiBTYWkgQW5raXRoIEF2ZXJpbmVuaSA8U2FpQW5raXRoLkF2ZXJpbmVuaUBhbWQuY29t
PgpTaWduZWQtb2ZmLWJ5OiBTYWkgQW5raXRoIEF2ZXJpbmVuaSA8U2FpQW5raXRoLkF2ZXJpbmVu
aUBhbWQuY29tPgpTaWduZWQtb2ZmLWJ5OiBQcmFuZWV0aCBWYWxsZW0gPHByYW5lZXRoLnZhbGxl
bUBhbWQuY29tPgotLS0KIGRyaXZlcnMvZ3B1L2RybS9hbWQvYW1ka2ZkL2tmZF9jaGFyZGV2LmMg
fCAxNiArKysrKysrKysrKysrKy0tCiAxIGZpbGUgY2hhbmdlZCwgMTQgaW5zZXJ0aW9ucygrKSwg
MiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGtmZC9r
ZmRfY2hhcmRldi5jIGIvZHJpdmVycy9ncHUvZHJtL2FtZC9hbWRrZmQva2ZkX2NoYXJkZXYuYwpp
bmRleCAyZDRkMDViNjAxZGQuLmI2MTZlOGM2N2U0ZiAxMDA2NDQKLS0tIGEvZHJpdmVycy9ncHUv
ZHJtL2FtZC9hbWRrZmQva2ZkX2NoYXJkZXYuYworKysgYi9kcml2ZXJzL2dwdS9kcm0vYW1kL2Ft
ZGtmZC9rZmRfY2hhcmRldi5jCkBAIC0xMzc5LDcgKzEzNzksNyBAQCBzdGF0aWMgaW50IGtmZF9p
b2N0bF9tYXBfbWVtb3J5X3RvX2dwdShzdHJ1Y3QgZmlsZSAqZmlsZXAsCiAJCWdvdG8gZ2V0X21l
bV9vYmpfZnJvbV9oYW5kbGVfZmFpbGVkOwogCX0KIAotCWZvciAoaSA9IGFyZ3MtPm5fc3VjY2Vz
czsgaSA8IGFyZ3MtPm5fZGV2aWNlczsgaSsrKSB7CisJZm9yIChpID0gMDsgaSA8IGFyZ3MtPm5f
ZGV2aWNlczsgaSsrKSB7CiAJCXBlZXJfcGRkID0ga2ZkX3Byb2Nlc3NfZGV2aWNlX2RhdGFfYnlf
aWQocCwgZGV2aWNlc19hcnJbaV0pOwogCQlpZiAoIXBlZXJfcGRkKSB7CiAJCQlwcl9kZWJ1Zygi
R2V0dGluZyBkZXZpY2UgYnkgaWQgZmFpbGVkIGZvciAweCV4XG4iLApAQCAtMTM4Nyw2ICsxMzg3
LDEyIEBAIHN0YXRpYyBpbnQga2ZkX2lvY3RsX21hcF9tZW1vcnlfdG9fZ3B1KHN0cnVjdCBmaWxl
ICpmaWxlcCwKIAkJCWVyciA9IC1FSU5WQUw7CiAJCQlnb3RvIGdldF9tZW1fb2JqX2Zyb21faGFu
ZGxlX2ZhaWxlZDsKIAkJfQorCQkvKgorCQkgKiBUaGUgVExCIGZsdXNoIGJlbG93IHdhbGtzIHRo
ZSB3aG9sZSBhcnJheSwgc28gZXZlcnkgSUQgaXMKKwkJICogY2hlY2tlZC4gVGhlIGZpcnN0IG5f
c3VjY2VzcyB3ZXJlIG1hcHBlZCBieSBhbiBlYXJsaWVyIGNhbGwuCisJCSAqLworCQlpZiAoaSA8
IGFyZ3MtPm5fc3VjY2VzcykKKwkJCWNvbnRpbnVlOwogCiAJCXBlZXJfcGRkID0ga2ZkX2JpbmRf
cHJvY2Vzc190b19kZXZpY2UocGVlcl9wZGQtPmRldiwgcCk7CiAJCWlmIChJU19FUlIocGVlcl9w
ZGQpKSB7CkBAIC0xNDgxLDEyICsxNDg3LDE4IEBAIHN0YXRpYyBpbnQga2ZkX2lvY3RsX3VubWFw
X21lbW9yeV9mcm9tX2dwdShzdHJ1Y3QgZmlsZSAqZmlsZXAsCiAJCWdvdG8gZ2V0X21lbV9vYmpf
ZnJvbV9oYW5kbGVfZmFpbGVkOwogCX0KIAotCWZvciAoaSA9IGFyZ3MtPm5fc3VjY2VzczsgaSA8
IGFyZ3MtPm5fZGV2aWNlczsgaSsrKSB7CisJZm9yIChpID0gMDsgaSA8IGFyZ3MtPm5fZGV2aWNl
czsgaSsrKSB7CiAJCXBlZXJfcGRkID0ga2ZkX3Byb2Nlc3NfZGV2aWNlX2RhdGFfYnlfaWQocCwg
ZGV2aWNlc19hcnJbaV0pOwogCQlpZiAoIXBlZXJfcGRkKSB7CiAJCQllcnIgPSAtRUlOVkFMOwog
CQkJZ290byBnZXRfbWVtX29ial9mcm9tX2hhbmRsZV9mYWlsZWQ7CiAJCX0KKwkJLyoKKwkJICog
VGhlIFRMQiBmbHVzaCBiZWxvdyB3YWxrcyB0aGUgd2hvbGUgYXJyYXksIHNvIGV2ZXJ5IElEIGlz
CisJCSAqIGNoZWNrZWQuIFRoZSBmaXJzdCBuX3N1Y2Nlc3Mgd2VyZSB1bm1hcHBlZCBieSBhbiBl
YXJsaWVyIGNhbGwuCisJCSAqLworCQlpZiAoaSA8IGFyZ3MtPm5fc3VjY2VzcykKKwkJCWNvbnRp
bnVlOwogCQllcnIgPSBhbWRncHVfYW1ka2ZkX2dwdXZtX3VubWFwX21lbW9yeV9mcm9tX2dwdSgK
IAkJCXBlZXJfcGRkLT5kZXYtPmFkZXYsIChzdHJ1Y3Qga2dkX21lbSAqKW1lbSwgcGVlcl9wZGQt
PmRybV9wcml2KTsKIAkJaWYgKGVycikgewotLSAKMi40My4wCgo=
