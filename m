Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE380606A32C
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 01:56:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jIdi4ldU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 47A4710F1C9;
	Sun, 13 Dec 2026 01:56:03 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010008.outbound.protection.outlook.com
 [40.93.198.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C0B3910EA09
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 01:55:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OoQ2/um3elU+bKZ0YzfnBPen0nYSZUi5NwBmjXnzMos4Sb6QX1gCiMpKsvGBmnOKiRuTHkyE4QDxxK0B+y15kTFA4CxGKOIW5iHWkC7w813tLBw+RP6tgCu9PppANcB7cyuPxWRM8iht412Vcqwj/oJfMzpvyW9SXKGxwa5/AWNHeVKjuBdkpI1krPozqOYvNhJ3KuJOTdBGNAOAaimyLOOGltr50qu9XUB5Wz0EEjvtsYpjSnu0tAlxoyVWrFwX0owFezLoY6FXcVC3NefXMdwaepLnZkiK3agGxKEKHBOFjBK8nSWzAlmzyAQnEdWDMMOhNbdogMzAWgY9IojAnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uXh0E0FmBiHEB/qMs5IbtthbOjp2ggnPtXYCW/aOs5I=;
 b=JSOJZqz7sP5dUtt2x5QuFsTdzLuoVH65dr2YAX03toZ7T7LgIdSdQHly7b9Az1rX0KG3MRJjE6aYW5Gf45LX8Pqyf6gVa1alCnvTIYYtfrV8FTZtdfG1mynvmnnH5FY7Kyi6IbqpVf0i7Oi6/gU2bQxlNXhD7K3hfqyhrY+4yGGeRrD/vvodbUbsM2K3NSRS0tu50M1wyls75wV+L7PoYh5S7BgbHCr0d2e87SDkC8Vd1cYFb8+qy8iZPdQwITpRVRprbFcPkjMAJZ4Ic9Y5bFQYOp0claikOw1h+BX/jNyxWwm0qfaqLTjVH4wxa+b5DxRe0f8FCj0K2E2fiiOd4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uXh0E0FmBiHEB/qMs5IbtthbOjp2ggnPtXYCW/aOs5I=;
 b=jIdi4ldUH1RLgQ2M0coRo2m7JWAvHFpKs3Ef6yYwIdJtN5dgid3tU/nQD6MQK6e0RXK1x27Ds3KIRWkGV9EP91PGWclTsTDHTOVk7pDeTlnkRP4NOwM2qxU6lq87DX5yFdUnGus3LpbTv/CR+FwhS33SEhXCjzLoeHtL4CZuRWo=
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by LV2PR12MB5749.namprd12.prod.outlook.com
 (2603:10b6:408:17f::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Sun, 13 Dec
 2026 01:55:46 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 01:55:46 +0000
From: "Vallem, Praneeth" <Praneeth.Vallem@amd.com>
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Kuehling, Felix" <Felix.Kuehling@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Koenig, Christian" <Christian.Koenig@amd.com>,
 "Yang, Philip" <Philip.Yang@amd.com>, "Averineni, Sai Ankith"
 <SaiAnkith.Averineni@amd.com>
Subject: [PATCH v3 0/5] drm/amdkfd: argument checks in the GPUVM memory ioctls
Thread-Topic: [PATCH v3 0/5] drm/amdkfd: argument checks in the GPUVM memory
 ioctls
Thread-Index: AQHdiqURULCr28KwfEeERd8iI7SG/w==
Date: Sun, 13 Dec 2026 01:55:46 +0000
Message-ID: <cover.1797115442.git.praneeth.vallem@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV2PR12MB903269:EE_|LV2PR12MB5749:EE_
x-ms-office365-filtering-correlation-id: 7c82afc2-5250-4910-1ff2-08df58bc3441
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|18002099003|38070700021|261026121527099003|261026140227099003|260925021311599003|260925022911599003|260925021911599003|261021123027099003|261022075727099003|261021121427099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|10067099003|56012099006|11063799006;
x-microsoft-antispam-message-info: xT0Q+4nn92UjLe4/ndzEXf2D6RMyYMlQ0t2hup3hx+Zwp8jFVIbi6/ypeKOtuHkgITcyOdTlnQLLgcqTLectfTQb/ettPrIiCzAz/UO6nGDDi/a/PBQWiIMcm44Z+ADiqIhGSs3+pIcpDZ2dym4+Hu3tb+wiZW5DgOl71zbHxuHedj7oJe7drKmfx/hZ2CE4nTq7jauesHHm1AFd2vuUFuzeNF1vdYnrrfbzN9gQzoWD5mOcLIIPDMp7CKKaRQTQ7KFGiXGB9dtSUjKKzNx1Aw5tM8eVGQpIdUBSkYQYs9vbPooSoJIObG/wwhrWSZ6xvMG12iuIqZs/30gt8PoyV5xMyN3E5fn8ra25Ro/2x44clXZSRHBHMbrA9R3Gd4i4sHeJmrwiyHf58p8nvUXeWraRWCdGJYQZCRWVRckomgTyTT5onQzKotTkZgzekxFhVCcjT3QxL+lnfO7vUY+By1iH5PtMk19p4WzaXtABBUN4ffiTfrmkpZg8lKyzk95n4nIy14lVoOS6LKTHGyovhdR1Ju1VbhGuSGdUz3DMoc4jRrEi4A/rN0gYlea/Xp7cNbuHgGxImFkpjSI+EYGEeBZJiQON9q+U0OJPPp4slFNIML93A/GsemyrnBas91QeJYsXgDSY6vWyAUY7KwKRiDhRUmJ0DGS+P4lR+3xcSYW4X3P2nYu1owihw56SOYuU
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(18002099003)(38070700021)(261026121527099003)(261026140227099003)(260925021311599003)(260925022911599003)(260925021911599003)(261021123027099003)(261022075727099003)(261021121427099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(10067099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?TUwrM1NTaC9xc3Z5enFDMDkyM0s3alVFTTJWK1NraFZpWEFaUzliSGNXVTYx?=
 =?utf-8?B?dTdVc21Xa2lJWGRESXRPWDF3WVFNd2kwd096SmNSMk5DUUVnaTZqalBRNEZT?=
 =?utf-8?B?b3FmSWU5aEFKTDMrTU1wdUFNMStyZ0ZQL1BFWWJ0b3JjcDVpbjNjZkR0STBH?=
 =?utf-8?B?MWM0NGdQOEkvWUhuQVl5WHNOWlVyQ3VPYXZaaEJHUUJod0RUbjJGOUYxZXQ2?=
 =?utf-8?B?dUs0TDNqOTZrL08xUVNkVURRLzh0N05oYXhWYlFPVklCanU1SUtOakoyOTN3?=
 =?utf-8?B?TjhnL3lyWjlqMlRDV2NsdTFmTGF2NlpMNVVzWDA4VmVUK2lvREozOFkzQVBB?=
 =?utf-8?B?eFlYcFBuSW16c1g1UGpYWUhaN2t4bmNOL3ZkaGlOUGwwbURoY2ovTVNWK202?=
 =?utf-8?B?eEZFSUJMMGRybkhnN1NzanRURG5xVi9hZlBmdzhNMDdqTGRwQzJEYml0Z2pv?=
 =?utf-8?B?TXlIZXdJcW51c1lOY2VXRm03QVJBcy90M1pIUkVucDllSVFOZlJJSCsreFlm?=
 =?utf-8?B?c21lQkdSall6N0hnbFYzTHFxeExNa0U3N3J0MnhsZ3luZjVxVUxjcmlsMG5t?=
 =?utf-8?B?UGhSK29Ua3R5UDhSYUEyZENvMzR1YzV1WmJ0dTBEOWUyQWxUWUowRmlrOXd1?=
 =?utf-8?B?dU9kVEd3V3AwWHErZFZrQXRtQUlqWjdhSzVnZE5xbnlVZXpqTjhnelhDL0Jv?=
 =?utf-8?B?SjhVazhwd0pWbGtTaXdyaDJuTHp2aHhTUnkzcW5ienJyVjlOYmlxWUhtdjJp?=
 =?utf-8?B?Smg4bDF4ZW9yZStLZ0FoVUwwdGRLaDAvamc5YkJwYWswblVzS0pYd3FvQUk0?=
 =?utf-8?B?bEIwVVhGakhBRE5GbHV5R2FIay90SnhMSUFZU1dweFcxTkhab3lBTFFUM3Zo?=
 =?utf-8?B?ZTMwRGI4NTZoR04veWNYMUhWSkJ4aU1sYU5wblBGNTk0c2JCaWxHN21obVhV?=
 =?utf-8?B?SzduMjdvUmhWcWgwd1QxVE15NVVpcXVnZStDV01JT09RNUYwUDhOekFrbkZy?=
 =?utf-8?B?WUV3ZnVMMlFWY0IwSXkzamZyWmtoUUhtcTJYVWNSMkVrNG1RWWMvaUcwMDRw?=
 =?utf-8?B?eWgrWGwvSGFkWDB1Z2h5Q21iQThUZldzNCtNbHk4eGsyMHRNMnhZVzNjWDN6?=
 =?utf-8?B?LzF2ZmxTUmlXNS9IWWQ0dmp1Yi9HQU9LU1h4dUt1V3g2RFVVbllPSVhuM2xE?=
 =?utf-8?B?bmp1OVErV2c2b3RNaGhIaFpEUjlkVkhLeGdqZElzRG4vVWxya211dklqUDNz?=
 =?utf-8?B?OEdlR1BGbVEzdjdUdXp2YTkyMzFjNDJmbTZCSjlEOURVQklReFAvd2REWkc1?=
 =?utf-8?B?TjR3UnN5NklrZXFpbVZGMkdTblFqQnRsZjZOc2hiOHpQSFYreVphYTZIbkMv?=
 =?utf-8?B?NWU5Qlc0a2hFdi90RlpVczZORzFPaUF0NWxsK0YvYzA4cXBRczNleXExWFAx?=
 =?utf-8?B?cms3TVJwVjRSOWZNTEFjYmxmTHl1VmlRQ251OVFsS3FGNVFnQ2l2cGdBNU1s?=
 =?utf-8?B?djZibjl4eWhGZDVacHFDbHQrZVNIbmFJR09UVTJ3QmtDWU84V2w2eGlZOFh5?=
 =?utf-8?B?MTYvYUVvblV1SzhpMFNaZWR1UWFEdGJQTmsreUhRWC95SFc4b2RtNVNWc1BV?=
 =?utf-8?B?YjlEaU1MUTljeE5BcWxnbDBSc1l5NWg2cGpaMXUrUnd1SlFqRk52bHcyOVlh?=
 =?utf-8?B?NEhjcHZhSjkwNmNXemRsRW1KdWZONGl4NnJuK0oza2dkWWtkMTRObWZjcGww?=
 =?utf-8?B?THY2bkI2OE04bG5xaXh2aU9jV3NwNjVOcWxuUGE3aHluT0xlL1ZlcUxCcEJM?=
 =?utf-8?B?bEVqckoyZGZadWdxeUgyQUxVaU92RWxubzRlQjR0WkRoTW4vV1ZHSTRpT1g0?=
 =?utf-8?B?UXVCN2Fqc29CRmk2ZkNmSWlUQTlhcDJoYzdoOFhBUU1KdlFsaVk4cnBJOCt6?=
 =?utf-8?B?NU1qWWRwWWNGY1B4V2N4bUpza2V0RFhiaXBYZUZpNmZXY2g3NWNPMVFDbTE5?=
 =?utf-8?B?ZCtvaDJCeXhPaEE4a1ZROUV3S1djOExtaFlNOUhIOVZvd1B2RHZYK3JodnFB?=
 =?utf-8?B?TnlzNHlWTm9ubW5FMDNuYXhYc3o4bk5tR3N0Y2RYNzVmTDBFTjRvdVRJZW9E?=
 =?utf-8?B?eTAzUTlJZHZUam85SnRacTMvVkQ1a3ljQlJINkhOZ2FiWUZnNHJUTE1KbU9B?=
 =?utf-8?B?ZmhYL3ZPb2hldU5zY01pN2lkRWQ4aGFBOVRqSW84NUt4Q2RmZTFwazFaSWNM?=
 =?utf-8?B?VzF4SUFzNDB6eUZGTEhRUkVTUnVQREp4NmppWWd6S25TMjZLeHlSb2ZzU3kr?=
 =?utf-8?Q?D1UgVRku16ikujSPD6?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c82afc2-5250-4910-1ff2-08df58bc3441
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 01:55:46.2914 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8L9Blzg/2RrT5NPfWzZ0Nkle/pgJnjsJAMldUx9Yxrga1/BM9GkzJepGI3uAuifr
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhpcyBzZXJpZXMgZml4ZXMgbWlzc2luZyBhcmd1bWVudCBjaGVja3MgaW4gdGhlIEtGRCBtZW1v
cnkgaW9jdGxzCnRoYXQgYW55IHByb2Nlc3Mgd2l0aCBhY2Nlc3MgdG8gL2Rldi9rZmQgYW5kIGEg
cmVuZGVyIG5vZGUgY2FuIHJlYWNoLgoKUGF0Y2hlcyAxIGFuZCAyIG1ha2UgTUFQX01FTU9SWV9U
T19HUFUgYW5kIFVOTUFQX01FTU9SWV9GUk9NX0dQVSBjaGVjawpldmVyeSBkZXZpY2UgSUQsIGlu
Y2x1ZGluZyB0aG9zZSBiZWxvdyBuX3N1Y2Nlc3MsIGFuZCByZWplY3QgYSBkZXZpY2Ugb24Kd2hp
Y2ggdGhlIHByb2Nlc3MgbmV2ZXIgY2FsbGVkIEFDUVVJUkVfVk0uIFdpdGhvdXQgdGhlbSwgYW4g
dW5rbm93biBJRApoaXRzIGEgV0FSTiBhbmQgdGhlIGNhbGwgcmV0dXJucyAwLCBhbmQgYSBkZXZp
Y2Ugd2l0aG91dCBhIFZNIGxlYWRzIHRvIGEKTlVMTCBwb2ludGVyIGRlcmVmZXJlbmNlLgoKUGF0
Y2ggMyByZWplY3RzIEFRTF9RVUVVRV9NRU0gb24gRE9PUkJFTEwgYW5kIE1NSU9fUkVNQVAgQk9z
LCB3aG9zZSBTRwp0YWJsZSB3b3VsZCBiZSB0d2ljZSB0aGUgc2l6ZSBvZiB0aGUgQk8uCgpQYXRj
aCA0IG1ha2VzIEFDUVVJUkVfVk0gcmVqZWN0IHRoZSByZW5kZXIgbm9kZSBmZCBvZiBhbm90aGVy
IEdQVSwgc28gYQpHUFUgY2FuIG5vIGxvbmdlciBiZSBib3VuZCB0byB0aGUgVk0gb2YgYSBkaWZm
ZXJlbnQgZGV2aWNlLgoKUGF0Y2ggNSBtYWtlcyBBTExPQ19NRU1PUllfT0ZfR1BVIHJlcXVpcmUg
ZXhhY3RseSBvbmUgb2YgdGhlIFZSQU0sIEdUVCwKVVNFUlBUUiwgRE9PUkJFTEwgYW5kIE1NSU9f
UkVNQVAgZmxhZ3MuIFRoZSBjb2RlIHRoYXQgaGFuZGxlcyB0aGUgQk8KdGVzdHMgdGhlc2UgZmxh
Z3MgaW4gZGlmZmVyZW50IG9yZGVycywgc28gYSBjb21iaW5hdGlvbiBtYWtlcyB0aGUKZG9tYWlu
LCB0aGUgbWVtb3J5IGFjY291bnRpbmcsIHRoZSBwaW5uaW5nIGFuZCB0aGUgbW1hcCBvZmZzZXQK
ZGlzYWdyZWUuCgpUaGUgc2VyaWVzIGlzIGJ1aWxkLXRlc3RlZCBvbiBhbWQtc3RhZ2luZy1kcm0t
bmV4dCAoVz0xIGNsZWFuIGZvciB0aGUKdG91Y2hlZCBmaWxlcykuIFBhdGNoZXMgMSB0byA1IHdl
cmUgdGVzdGVkIHdpdGggdW5pdCB0ZXN0cyBvbiBvdXIgdHJlZQooZWFjaCBmYWlscyB3aXRoIGl0
cyBwYXRjaCByZXZlcnRlZCBhbmQgcGFzc2VzIHdpdGggaXQpLCBhbmQgcGF0Y2hlcyAxCnRvIDQg
YWxzbyB3aXRoIHJlcHJvZHVjZXJzIG9uIGFuIGVtdWxhdGVkIEdQVS4gUGF0Y2ggNSBoYXMgdW5p
dCB0ZXN0cwpvbmx5LgoKdjM6Ci0gUGF0Y2ggNSByZXBsYWNlcyB2MiBwYXRjaCA2ICh3aGljaCBy
ZWplY3RlZCBvbmx5IFZSQU0gb3IgR1RUIHRvZ2V0aGVyCiAgd2l0aCBET09SQkVMTCBvciBNTUlP
X1JFTUFQKSBhbmQgdjIgcGF0Y2ggMyAoVVNFUlBUUiB0b2dldGhlciB3aXRoCiAgRE9PUkJFTEwg
b3IgTU1JT19SRU1BUCk6IHRoZSByZXZpZXcgb2YgdjIgcG9pbnRlZCBvdXQgdGhhdCBWUkFNIHwg
R1RULAogIERPT1JCRUxMIHwgTU1JT19SRU1BUCBhbmQgVVNFUlBUUiB3aXRoIFZSQU0gb3IgR1RU
IHdlcmUgc3RpbGwgYWNjZXB0ZWQuCi0gRHJvcHBlZCB2MiBwYXRjaCA3ICJETUEgbWFwIGFuIE1N
SU9fUkVNQVAgQk8gb24gaXRzIG93biBHUFUgdG9vIjogaXQKICB3b3VsZCBtYWtlIG1hcHBpbmcg
dGhlIEhEUCBmbHVzaCBwYWdlIGZhaWwgdW5kZXIgZm9yY2VkIHN3aW90bGIKICAobWVtb3J5LWVu
Y3J5cHRlZCBndWVzdHMsIHN3aW90bGI9Zm9yY2UpIGFuZCBoYXMgbm90IGJlZW4gdGVzdGVkIHdp
dGgKICBhIHRyYW5zbGF0aW5nIElPTU1VLiBJdCB3aWxsIGJlIHJlcG9zdGVkIHNlcGFyYXRlbHkg
b25jZSBpdCBrZWVwcyB0aGUKICBzaGFyZWQgbWFwcGluZyB3aGVyZSBubyB0cmFuc2xhdGlvbiBp
cyBuZWVkZWQgYW5kIGhhcyBiZWVuIHRlc3RlZC4KLSBDb21taXQgbWVzc2FnZXM6IHRoZSBVTk1B
UCBmbHVzaC1sb29wIGNyYXNoIGlzIG5vdyBkZXNjcmliZWQgaW4gcGF0Y2gKICAyLCB0aGUgYmVo
YXZpb3VyIGNoYW5nZSBmb3IgYW4gdW5rbm93biBJRCBiZWxvdyBuX3N1Y2Nlc3MgaW4gcGF0Y2gg
MSwKICBhbmQgdGhlIGNvbmRpdGlvbnMgb2YgZWFjaCBjYXNlIGluIHBhdGNoIDUuCi0gQ29tbWVu
dHMgcmV3cmFwcGVkIHRvIDgwIGNvbHVtbnMuCgp2MjogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcv
YW1kLWdmeC9jb3Zlci4xNzk3MTA5MjE3LmdpdC5wcmFuZWV0aC52YWxsZW1AYW1kLmNvbS8KdjE6
IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FtZC1nZngvY292ZXIuMTc5NzEwMjAwMi5naXQucHJh
bmVldGgudmFsbGVtQGFtZC5jb20vCgpQcmFuZWV0aCBWYWxsZW0gKDUpOgogIGRybS9hbWRrZmQ6
IGNoZWNrIGV2ZXJ5IGRldmljZSBJRCBpbiB0aGUgbWFwIGFuZCB1bm1hcCBpb2N0bHMKICBkcm0v
YW1ka2ZkOiByZWplY3QgZGV2aWNlcyB3aXRob3V0IGEgVk0gaW4gdGhlIG1hcCBhbmQgdW5tYXAg
aW9jdGxzCiAgZHJtL2FtZGtmZDogcmVqZWN0IEFRTF9RVUVVRV9NRU0gZm9yIERPT1JCRUxMIGFu
ZCBNTUlPX1JFTUFQIEJPcwogIGRybS9hbWRrZmQ6IHJlamVjdCB0aGUgcmVuZGVyIGZkIG9mIGFu
b3RoZXIgR1BVIGluIEFDUVVJUkVfVk0KICBkcm0vYW1ka2ZkOiByZXF1aXJlIGV4YWN0bHkgb25l
IG1lbW9yeSB0eXBlIGluIEFMTE9DX01FTU9SWV9PRl9HUFUKCiAuLi4vZ3B1L2RybS9hbWQvYW1k
Z3B1L2FtZGdwdV9hbWRrZmRfZ3B1dm0uYyAgfCAxNyArKysrKysrKystCiBkcml2ZXJzL2dwdS9k
cm0vYW1kL2FtZGtmZC9rZmRfY2hhcmRldi5jICAgICAgfCAzMSArKysrKysrKysrKysrKysrKy0t
CiBkcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGtmZC9rZmRfcHJvY2Vzcy5jICAgICAgfCAyMiArKysr
KysrKy0tLS0tCiAzIGZpbGVzIGNoYW5nZWQsIDYwIGluc2VydGlvbnMoKyksIDEwIGRlbGV0aW9u
cygtKQoKLS0gCjIuNDMuMAoK
