Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA53606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 07:23:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GgqXyzMV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C82D112DA2;
	Fri, 11 Dec 2026 07:23:14 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013003.outbound.protection.outlook.com
 [40.107.201.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 03097112DA2;
 Fri, 11 Dec 2026 07:23:09 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xD4gFnJ5wNRMg5sDWqsUqp5CxzLbmVFOJoQamOWG15wI50c9mxz1PQtqCuuh4ZJ98HQql/2Ea2ToFomVLlzowc2FDwxNIOf+kVX3aXooQviX1iuOCn7xWhDHzs7KZSEyBZKHA9Vr4L2nKL5QEPNJe+rFaXVFkyde+u8qZf6pf2lzD2BPerqNuQ0n8TxTxfDWwf7RRDX2iMxCv2orfsMEQToq1i31epDoxgxc6MbCJj3OvbOm8FYOxJiQ3Hvp8bbDDqiwUiVeyjNVomdcrB1cM11xk51RYHnJ/jKii2h+eSyW3DgFUnpqs0RAeuBG7TQk49nx5qmd4V36i9yF9hY1yA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wNdLkdjJekHWQV1Rgos0DRycVfKkFmjW4o9Ng0LHsck=;
 b=Rvjtbz8P8YlXx1DuAstjwxMdEEvDowOKvp8qozOk+UuwgAOS6iAfXtq0Ji1DwXhDQM2qcXTqOD07M32CDnx+TVSPs68rw+gk+Bi37kgSyyD0xB4C7LcZZwvOwR+5g2XFbu7ljgB1cmcre/I/kz4RpQhmpTW987ZAzlSLw0UklXAhYrik8p4KlO0bjz5u9tW0A4KCurFDJUalUTW8Itz5pLC67g7T93ErGmIQBVJFOPdcJtp1wnZHqCNUfEYwEGC2iyPqiL6hM8lfMZ/+3Aesc1qKckls12+5Ft+jzR814Z//m5peyuZQ3oA6fXcspTFOstxEANJjeYkA3XhhwCsSig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wNdLkdjJekHWQV1Rgos0DRycVfKkFmjW4o9Ng0LHsck=;
 b=GgqXyzMVDmEU33zlCT+V7+pOruzIR0zt80KGaX3lu3U53YiS1Ik7LFlU/lgKFHcqHwd2a5fiBSKZDXnarsNS68hfIwdjlOdaN5tNUD3ZAlNCZJ+1pMOVaMiQS2T2FbzU8aqxiF7xn/Y1fPCestw7gYWiIghj0n61mDjWgjA8lqo=
Received: from MW4SPRMB0025.namprd12.prod.outlook.com (2603:10b6:303:18f::13)
 by DS6PR12MB745092.namprd12.prod.outlook.com (2603:10b6:8:52c::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 07:23:05 +0000
Received: from MW4SPRMB0025.namprd12.prod.outlook.com
 ([fe80::8743:fbd4:589c:9ed3]) by MW4SPRMB0025.namprd12.prod.outlook.com
 ([fe80::8743:fbd4:589c:9ed3%6]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 07:23:05 +0000
From: "Liang, Prike" <Prike.Liang@amd.com>
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "maarten.lankhorst@linux.intel.com" <maarten.lankhorst@linux.intel.com>,
 "mripard@kernel.org" <mripard@kernel.org>
CC: "tzimmermann@suse.de" <tzimmermann@suse.de>,
 =?utf-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Li, Sun peng (Leo)" <Sunpeng.Li@amd.com>
Subject: RE: [PATCH 1/3] drm/vblank: Stop drm_crtc_wait_one_vblank() when
 vblank is turned off
Thread-Topic: [PATCH 1/3] drm/vblank: Stop drm_crtc_wait_one_vblank() when
 vblank is turned off
Thread-Index: AQHdfYPsp9savHSRvU6x6cmlZdPLurdXfEIw
Date: Fri, 11 Dec 2026 07:23:05 +0000
Message-ID: <MW4SPRMB002593B24F2A6521EF3F4662FB532@MW4SPRMB0025.namprd12.prod.outlook.com>
References: <20261126085528.820182-1-Prike.Liang@amd.com>
In-Reply-To: <20261126085528.820182-1-Prike.Liang@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-11T06:48:35.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4SPRMB0025:EE_|DS6PR12MB745092:EE_
x-ms-office365-filtering-correlation-id: e1932fe4-c651-4f51-6054-08df5757991a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|11063799006|56012099006|18002099003|22082099003|261022075727099003|261021123027099003|261021121427099003|261022115727099003|261028144727099003|261026140227099003|10067099003|261022105027099003|261026121527099003|261009223027099003|261102130727099003|261009221227099003|261102123227099003|38070700021;
x-microsoft-antispam-message-info: RnmfzWQIYKJ+3Glnlk3+d71meN3PIhbWHE7jmEbLDdyZBZQ8rPLlBdvBIGEEp6SA0uZtNubvX6/5IpJkK7Dn9HyzYF0wqpFukX65rKvY//RWCTlYNocuGrLwcTMDZS43Tfy3mO6HODil8qNS1yWVpgu065WQ1GUSuM1aGzRi9HYDAOcuH2uPorzZhlMrAQyxjKos84HGF79y+07ctnjr0dFntkkhDPBE6XvEGU3esal+cleXO6Zrhp91ukfmKqF3PJ6tdyuvQYy0g/CkKJir0cteixIsP8N+FdtNozvPROW0frf+LlZhl1dkEpiVM0yaUF6VR+FUON/rCLTQSxF0nqhx1g18FIgtFx4C8UyXz01C/EhanVZLjpBYzPWsHkAJ045crnLmXi95QI2NUEXZWwcIVMT2Ht8bqFuFk372baISPCvSmmW9W8gcgysiTVkAi3SlQHD/RQoZJPeozpbPDwHlJqWaDXvCOT+NfW8Ftyo8DMNq1QdlVu73Hq9CYIk41loIyvanYrYTOTcOWxc7yDFl+HqpBO6Ef/5nd12a9n2X/iB5CPM0ojxVygmovQ1wEo+i32B0LJboOd5GXrvmpXE/68wdiLsh3kWkwDAuY5Qk2N4OA0LLRNXVzYxHqr7tGCeeeDaAnny0J521OO2+6SL8xv3GPll+IJKN1XLwwKsresFJq7ErqxINTmFnpkwr
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4SPRMB0025.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(56012099006)(18002099003)(22082099003)(261022075727099003)(261021123027099003)(261021121427099003)(261022115727099003)(261028144727099003)(261026140227099003)(10067099003)(261022105027099003)(261026121527099003)(261009223027099003)(261102130727099003)(261009221227099003)(261102123227099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?azJQZkN2WmZMWHVpNTFaRWswemYyTmV0YWVBOVY0K2kxYU9uT3phUkE5cTNj?=
 =?utf-8?B?VVV1R1R4S0NnTlFIUm5jb2RpY000UlFrSmJTL0xoVUpmUlpDblNzMmxHRXh0?=
 =?utf-8?B?WkRvTythQnJDOVNpc1h1YW9RMitQdTY5bTNHVFhaVDJtRzVkUjcxb25VaTVm?=
 =?utf-8?B?V2tTRjRlYnBKU3pKM3p1dlF1a0hyOFltYm95V3RuU1F6Rjc2QlFrdFpTVkhn?=
 =?utf-8?B?dmZ0Y2xSZG9Kc3JXL0tJNzlLWkdiRkpjMnFqMlBOMUtLUmhrUGhvMXZuL2xN?=
 =?utf-8?B?ODMrOW5vQVZvZHplYm00M1AzZjdwYWswOGxZUzljdUx6WWdmK1JtR3BmQ0tp?=
 =?utf-8?B?WGNKTXRaeW5PVFJyZy8zTVJLaThsenBlMDV6QVVVRUpmdTl4ZklqckxPcGxS?=
 =?utf-8?B?eVphRFArdGFsb1lLTE16cW1lWDA3aFVucVNWVDVDemRFZlZtY1Y4b1Z1UEhO?=
 =?utf-8?B?QjFxTnl6VDl0MnYvOCtKSzBiMjlTdDlIR0FDcTZoTys3d0l6Z1k5dTh5Q0x4?=
 =?utf-8?B?eDIvZTJoRkxFTTdjY3ovUWcxbjc2THpvTFFZUWpHMXBMRCtBaW1lTmJrZ25i?=
 =?utf-8?B?UjdDbVhwdm5pdmFRTEM0aHkvVm5qVTRWQWtHY0ZNNlNjV2VtYW9rZ2xaUGV6?=
 =?utf-8?B?NDV0RU5SYldHL1JRQ2hrbUxaN1JNSGJPUHNLVE9kWEFuUzIxbHI0aUkzclJR?=
 =?utf-8?B?VXVqbCtUODFLNHZOeWhPdTQyc3p1TkFlUm5xT2E3WWxOSzJ1RmhxNmdVdUNX?=
 =?utf-8?B?ZHhpcVcvZFNsTEVKeXdtVlNhVHVDRHowd2llU2htbTVsdUMwSzlVblZoUnpB?=
 =?utf-8?B?Qmtia0JlZXZabGJiRFcwdDBMQVc2Y2VKLzh2LzZzWkpGUU90OG0yd095T0hV?=
 =?utf-8?B?RXUxNmJCNFp5Vjd1bnE4Nlh6WEdtTlprWFhURDBMOEIwY2d4ejgvWlJtMndL?=
 =?utf-8?B?MHE4aitZN3dTQzFmbFhCVitpKzVicTZkNTMydXorQ3JzalAvRUxrbGV6QTVr?=
 =?utf-8?B?NFFDQkRjclZLbWdNKzhzVjhMNEt4SnptWUkwN1pzWmJhYUNBek1WTTA1cHBE?=
 =?utf-8?B?dVVDQ2JIcUwwMXBSWThDTFBrU3RmTkJPUStQbzltVWVIenNhWlhKSGFLQ29Z?=
 =?utf-8?B?WHgvMnFuakFVUXh0WG9pSTZlek4zMFh4bWErZ3MyQzN6di9CcHlxeU96TnV4?=
 =?utf-8?B?SnhjMzIxdGZaTUR6TG9oQWoyVERvQm9qZFYvbVN0NUliYWxsWEJHZVBEalZL?=
 =?utf-8?B?SlFCVFV1T0RJWm0xQysxZHgvSnU4SlYzeU82ZCtmejVld1hmR2Q1SkdsQ0Nv?=
 =?utf-8?B?RE5seGxUZkdXUXA0d0tXMlBzcm5aYmVpTW5mVW83bHI1NmdIUSsvTlVHRFhW?=
 =?utf-8?B?MkhqbEd1VURqSXp0eWFhbjVkVS9Zd3hlQ0IzdjdHNmxLUWtQMVlmb1hBR3FR?=
 =?utf-8?B?MmsrQmZia0d5L3ZkdFhDUVRMVVR2OEZaMzVjeTdDTEpWdzg2SlJWd0tnZlRy?=
 =?utf-8?B?cDd2TURPa2YybjNraTVWSk03MldLdkhUQkxKUm52OWxNendwS2dyY1FWSDhy?=
 =?utf-8?B?aUtzanZPaXRKam9aTUR6eVNQVXdydW5nK0tmUmRKTnFyL2hweW9CQjZvUjNv?=
 =?utf-8?B?dWlHVitTTDA2czJHRGpTd21NZko4Y3VjZzZIaWdVbEVzaURpMjlhK2M1UmhN?=
 =?utf-8?B?T2o0NjdKeENqbW0veE1DT2dndlA3UlVObUY0aml5T1daUkovbHNpT0tJWXEy?=
 =?utf-8?B?aS9MQTRxaDBFaTZEVjExdFYzTnBPNkZOYmsvUFpiRVEyK2kydmdOM2VZRmV5?=
 =?utf-8?B?ZkFDYVlqZ0lhWjFQdjBBcmJEUnhCb0pTTE4xR2JQWmgya0FIOVRmaHlGL2ts?=
 =?utf-8?B?TW85Z05vTndpUGlPN0pNSGJXRDByalN3VDMwb1I5Vkh0eVBaMTJVOFFmbTlB?=
 =?utf-8?B?TnZuKzMzUU5lQkVHQUozbDNLeU1DY0tiejJXb2JuZEZRaEhSWUNtRlB1NGUz?=
 =?utf-8?B?V3NxMytDVzRQaGJBMmtTU0FMZ0JRVjlwUmdOeTdxWkVzWGRYemdlN2Z3QjhF?=
 =?utf-8?B?bllBc3N3WGJhK01MK2draWdETlcwRzc3MEo1cncrVGQyOW1EMmJmV1diY01x?=
 =?utf-8?B?Y0RpWXAwYXZjeDFXMUNmTEVFVVRDRnkvRC9sSUtiT1FVYUY1RkVuYUZCS3lS?=
 =?utf-8?B?YVI5cW9MNUxWU2NnVGdLcGgwcnd2Ym15QjdRRGozdC9XK05RYlJLZnAwcUFJ?=
 =?utf-8?B?cEhsS3hQTlQ5NzR1ZHZad1hjN09xT3FKUHh5eHVIZGpnZUE2dDN1YmN4bjNG?=
 =?utf-8?Q?MWSXD0nI37yqgYs561?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4SPRMB0025.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e1932fe4-c651-4f51-6054-08df5757991a
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 07:23:05.1686 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: nhda9PMoogVdQu/oOU60NAnnk8XTj/kkGw1Kf/8ccn7cw5bAuCGl8FsH6Xd1eokV
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB745092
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QU1EIEdlbmVyYWwNCg0KSGkgZm9sa3MsDQoNCkknZCBsaWtlIHRvIGdldCBlODU4ZWY0Y2NjZTkg
KCJkcm0vdmJsYW5rOiBTdG9wIGRybV9jcnRjX3dhaXRfb25lX3ZibGFuaygpDQp3aGVuIHZibGFu
ayBpcyB0dXJuZWQgb2ZmIikgYmFja3BvcnRlZCB0byBsaW51eC03LjMueSBvbmNlIGl0IHJlYWNo
ZXMNCm1haW5saW5lLiBJdCBmaXhlcyBhIG9uZS1zZWNvbmQgc3RhbGwgYW5kIGEgc3B1cmlvdXMg
dGltZW91dCB3YXJuaW5nDQp0aGF0IGNhbiBvY2N1ciBpZiB2YmxhbmsgaXMgZGlzYWJsZWQgd2hp
bGUgYSBjYWxsZXIgaXMgd2FpdGluZy4NCg0KSWYgdjcuNC1yYzcgc2hpcHMgd2l0aG91dCB0aGUg
Zml4LCBjb3VsZCB5b3UgcGxlYXNlIGNoZXJyeS1waWNrIGl0IGludG8NCmRybS1taXNjLWZpeGVz
IGZvciB0aGUgZmluYWwgNy40IHJlbGVhc2UgYW5kIGFkZCBDYzogc3RhYmxlQHZnZXIua2VybmVs
Lm9yZyAjIHY3LjMgdG8gdGhlDQpjaGVycnktcGljayBmb3Igc3RhYmxlIHBpY2t1cD8NCg0KUmVn
YXJkcywNCiAgICAgIFByaWtlDQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJv
bTogTGlhbmcsIFByaWtlIDxQcmlrZS5MaWFuZ0BhbWQuY29tPg0KPiBTZW50OiBUaHVyc2RheSwg
Tm92ZW1iZXIgMjYsIDIwMjYgNDo1NSBQTQ0KPiBUbzogYW1kLWdmeEBsaXN0cy5mcmVlZGVza3Rv
cC5vcmc7IGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmcNCj4gQ2M6IHR6aW1tZXJtYW5u
QHN1c2UuZGU7IExpYW5nLCBQcmlrZSA8UHJpa2UuTGlhbmdAYW1kLmNvbT47IFZpbGxlIFN5cmrD
pGzDpA0KPiA8dmlsbGUuc3lyamFsYUBsaW51eC5pbnRlbC5jb20+DQo+IFN1YmplY3Q6IFtQQVRD
SCAxLzNdIGRybS92Ymxhbms6IFN0b3AgZHJtX2NydGNfd2FpdF9vbmVfdmJsYW5rKCkgd2hlbiB2
YmxhbmsgaXMNCj4gdHVybmVkIG9mZg0KPg0KPiBkcm1fY3J0Y192Ymxhbmtfb2ZmKCkgdHVybnMg
b2ZmIHRoZSB2YmxhbmsgaW50ZXJydXB0IGV2ZW4gd2hpbGUgc29tZW9uZSBob2xkcyBhDQo+IHZi
bGFuayByZWZlcmVuY2UgYW5kIHdhaXRzIGZvciBhIHZibGFuay4gSXQgdGhlbiB3YWtlcyB1cCB0
aGUgdmJsYW5rIHdhaXQgcXVldWUuDQo+IERSTV9JT0NUTF9XQUlUX1ZCTEFOSyBzdG9wcyB3YWl0
aW5nIGF0IHRoaXMgcG9pbnQsIGJlY2F1c2UgaXRzIHdhaXQgY29uZGl0aW9uDQo+IGFsc28gY2hl
Y2tzIHdoZXRoZXIgdmJsYW5rIGlzIHN0aWxsIGVuYWJsZWQuDQo+DQo+IGRybV9jcnRjX3dhaXRf
b25lX3ZibGFuaygpIG9ubHkgY2hlY2tzIHdoZXRoZXIgdGhlIHZibGFuayBjb3VudCBoYXMgY2hh
bmdlZC4NCj4gT25jZSB2YmxhbmsgaXMgb2ZmLCB0aGUgY291bnQgZG9lc24ndCBjaGFuZ2UsIHNv
IHRoZSB3b2tlbiB3YWl0ZXIgc2xlZXBzIGFnYWluIHVudGlsDQo+IHRoZSB3YWl0IHRpbWVzIG91
dCBhZnRlciBvbmUgc2Vjb25kIGFuZCB3YXJucyAidmJsYW5rIHdhaXQgdGltZWQgb3V0Ii4gVGhp
cw0KPiBoYXBwZW5zLCBmb3IgZXhhbXBsZSwgd2hlbiB0aGUgZmJkZXYgZGFtYWdlIHdvcmtlciBv
ciBGQklPX1dBSVRGT1JWU1lOQw0KPiB3YWl0cyBmb3IgYSB2Ymxhbmsgd2hpbGUgdGhlIGRyaXZl
ciB0dXJucyB0aGUgQ1JUQyBvZmYgZm9yIHN1c3BlbmQgb3IgYSBHUFUgcmVzZXQuDQo+DQo+IE1h
a2UgZHJtX2NydGNfd2FpdF9vbmVfdmJsYW5rKCkgYWxzbyBzdG9wIHdhaXRpbmcgd2hlbiB2Ymxh
bmsgaXMgdHVybmVkIG9mZiwgYW5kDQo+IHJldHVybiAtRUlOVkFMIGlmIG5vIHZibGFuayBwYXNz
ZWQsIHRoZSBzYW1lIGVycm9yIHRoYXQNCj4gZHJtX3ZibGFua19nZXQoKSByZXR1cm5zIHdoZW4g
dmJsYW5rIGlzIG9mZi4gVGhlIHdhaXQgY29uZGl0aW9uIGlzIGNoZWNrZWQgYmVmb3JlDQo+IGdv
aW5nIHRvIHNsZWVwLCBzbyB0aGlzIGFsc28gY292ZXJzIHZibGFuayBiZWluZyB0dXJuZWQgb2Zm
IGJldHdlZW4gZHJtX3ZibGFua19nZXQoKQ0KPiBhbmQgdGhlIHdhaXQuIFdhaXRzIHRoYXQgc2Vl
IGEgdmJsYW5rIG9yIHRpbWUgb3V0IGJlaGF2ZSBhcyBiZWZvcmUuDQo+DQo+IFRoZSB0d28gY2Fz
ZXMgZGlmZmVyIGluIHRoYXQgZHJtX2NydGNfd2FpdF9vbmVfdmJsYW5rKCkgd2FybnMgInZibGFu
ayBub3QgYXZhaWxhYmxlIg0KPiBpZiBkcm1fdmJsYW5rX2dldCgpIGZhaWxzLCBidXQgZG9lc24n
dCB3YXJuIGlmDQo+IGRybV9jcnRjX3ZibGFua19vZmYoKSBlbmRzIHRoZSB3YWl0LiBUaGF0IGlz
IGludGVudGlvbmFsOiBpdCdzIGEgZmFpbHVyZSB0byBjYWxsIHRoZQ0KPiBmdW5jdGlvbiB3aGls
ZSB2YmxhbmsgaXMgb2ZmLCBidXQgYSB3YWl0ZXIsIHN1Y2ggYXMgdGhlIGZiZGV2IGRhbWFnZSB3
b3JrZXIsIGNhbid0DQo+IGtlZXAgdGhlIENSVEMgZnJvbSBiZWluZyB0dXJuZWQgb2ZmIG1lYW53
aGlsZS4gVGhlIGVycm9yIG9ubHkgdGVsbHMgdGhlIGNhbGxlciB0aGF0DQo+IG5vIG1vcmUgdmJs
YW5rcyBhcmUgY29taW5nLg0KPg0KPiBMaW5rOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9yLzIw
MjYxMTE5MDgyNDI0LjU1NDg0MS0xLVByaWtlLkxpYW5nQGFtZC5jb20NCj4gRml4ZXM6IGU4NDUw
ZjUxYTRiMyAoImRybS9pcnE6IEltcGxlbWVudCBhIGdlbmVyaWMgdmJsYW5rX3dhaXQgZnVuY3Rp
b24iKQ0KPiBDYzogVGhvbWFzIFppbW1lcm1hbm4gPHR6aW1tZXJtYW5uQHN1c2UuZGU+DQo+IENj
OiBWaWxsZSBTeXJqw6Rsw6QgPHZpbGxlLnN5cmphbGFAbGludXguaW50ZWwuY29tPg0KPiBBc3Np
c3RlZC1ieTogQ29waWxvdDpjbGF1ZGUtb3B1cy01LjUNCj4gU2lnbmVkLW9mZi1ieTogUHJpa2Ug
TGlhbmcgPFByaWtlLkxpYW5nQGFtZC5jb20+DQo+IFJldmlld2VkLWJ5OiBWaWxsZSBTeXJqw6Rs
w6QgPHZpbGxlLnN5cmphbGFAbGludXguaW50ZWwuY29tPg0KPiAtLS0NCj4gIGRyaXZlcnMvZ3B1
L2RybS9kcm1fdmJsYW5rLmMgfCAxNiArKysrKysrKysrKysrLS0tDQo+ICAxIGZpbGUgY2hhbmdl
ZCwgMTMgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkNCj4NCj4gZGlmZiAtLWdpdCBhL2Ry
aXZlcnMvZ3B1L2RybS9kcm1fdmJsYW5rLmMgYi9kcml2ZXJzL2dwdS9kcm0vZHJtX3ZibGFuay5j
IGluZGV4DQo+IGY5MGZiMmQxM2U0Mi4uMDJhYmVkNTMyNGNlIDEwMDY0NA0KPiAtLS0gYS9kcml2
ZXJzL2dwdS9kcm0vZHJtX3ZibGFuay5jDQo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9kcm1fdmJs
YW5rLmMNCj4gQEAgLTEzMDMsNyArMTMwMyw5IEBAIEVYUE9SVF9TWU1CT0woZHJtX2NydGNfdmJs
YW5rX3B1dCk7DQo+ICAgKg0KPiAgICogVGhpcyB3YWl0cyBmb3Igb25lIHZibGFuayB0byBwYXNz
IG9uIEBjcnRjLCB1c2luZyB0aGUgaXJxIGRyaXZlciBpbnRlcmZhY2VzLg0KPiAgICogSXQgaXMg
YSBmYWlsdXJlIHRvIGNhbGwgdGhpcyB3aGVuIHRoZSB2YmxhbmsgaXJxIGZvciBAY3J0YyBpcyBk
aXNhYmxlZCwgZS5nLg0KPiAtICogZHVlIHRvIGxhY2sgb2YgZHJpdmVyIHN1cHBvcnQgb3IgYmVj
YXVzZSB0aGUgY3J0YyBpcyBvZmYuDQo+ICsgKiBkdWUgdG8gbGFjayBvZiBkcml2ZXIgc3VwcG9y
dCBvciBiZWNhdXNlIHRoZSBjcnRjIGlzIG9mZi4gVGhlIHdhaXQNCj4gKyB0ZXJtaW5hdGVzDQo+
ICsgKiBlYXJseSB3aXRoIGFuIGVycm9yIGlmIGRybV9jcnRjX3ZibGFua19vZmYoKSBkaXNhYmxl
cyB0aGUgdmJsYW5rIGlycQ0KPiArIGJlZm9yZQ0KPiArICogYSB2YmxhbmsgcGFzc2VzLg0KPiAg
ICoNCj4gICAqIFJldHVybnM6IDAgb24gc3VjY2VzcywgbmVnYXRpdmUgZXJyb3Igb24gZmFpbHVy
ZXMuDQo+ICAgKi8NCj4gQEAgLTEzMjMsMTQgKzEzMjUsMjIgQEAgaW50IGRybV9jcnRjX3dhaXRf
b25lX3ZibGFuayhzdHJ1Y3QgZHJtX2NydGMgKmNydGMpDQo+ICAgICAgIGxhc3QgPSBkcm1fdmJs
YW5rX2NvdW50KGRldiwgcGlwZSk7DQo+DQo+ICAgICAgIHJldCA9IHdhaXRfZXZlbnRfdGltZW91
dCh2YmxhbmstPnF1ZXVlLA0KPiAtICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgbGFzdCAh
PSBkcm1fdmJsYW5rX2NvdW50KGRldiwgcGlwZSksDQo+ICsgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICBsYXN0ICE9IGRybV92YmxhbmtfY291bnQoZGV2LCBwaXBlKSB8fA0KPiArICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIVJFQURfT05DRSh2YmxhbmstPmVuYWJsZWQpLA0KPiAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgbXNlY3NfdG9famlmZmllcygxMDAwKSk7DQo+
DQo+ICAgICAgIGRybV9XQVJOKGRldiwgcmV0ID09IDAsICJ2Ymxhbmsgd2FpdCB0aW1lZCBvdXQg
b24gY3J0YyAlaVxuIiwgcGlwZSk7DQo+DQo+ICsgICAgIGlmICghcmV0KQ0KPiArICAgICAgICAg
ICAgIHJldCA9IC1FVElNRURPVVQ7DQo+ICsgICAgIGVsc2UgaWYgKGxhc3QgPT0gZHJtX3ZibGFu
a19jb3VudChkZXYsIHBpcGUpKQ0KPiArICAgICAgICAgICAgIHJldCA9IC1FSU5WQUw7IC8qIGRy
bV9jcnRjX3ZibGFua19vZmYoKSBlbmRlZCB0aGUgd2FpdCAqLw0KPiArICAgICBlbHNlDQo+ICsg
ICAgICAgICAgICAgcmV0ID0gMDsNCj4gKw0KPiAgICAgICBkcm1fdmJsYW5rX3B1dChkZXYsIHBp
cGUpOw0KPg0KPiAtICAgICByZXR1cm4gcmV0ID8gMCA6IC1FVElNRURPVVQ7DQo+ICsgICAgIHJl
dHVybiByZXQ7DQo+ICB9DQo+ICBFWFBPUlRfU1lNQk9MKGRybV9jcnRjX3dhaXRfb25lX3ZibGFu
ayk7DQo+DQo+IC0tDQo+IDIuMzQuMQ0KDQo=
