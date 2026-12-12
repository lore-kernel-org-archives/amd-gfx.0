Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A4B606A31A
	for <amd-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 19:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Wyq3DxTl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4BF4510F049;
	Sat, 12 Dec 2026 19:01:20 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010063.outbound.protection.outlook.com [52.101.85.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D33C110E635
 for <amd-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 19:01:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vbd7FfhfWAR2eQDdba5P5DnAwskpPZ9UnJf/yI7wuasOgXdbcQL3/c8lgckR2woR3K4tl4pa41WOOxYpKXk6zc46t3dmi7hUHdTWpb7ZS0FtWMCR+hbund5Ge5x03rhTuyQdf+Pqp36jjX1bPgLMW0mKgKG4jfIVEdSr88O++PchXh0tCHnMs9MhHor3i3tIb28k3ar73N2XcE2JjT7b5osLTZr2hcZcUQeuA5ta4/EYSGr5olybfrGub1ErRrfoCWO7LTb8i/Yk/hqPHw/hTvrhAjY1uZ0ec4cqHl7VIHAedr2rOzeNgTLXM65EWnJW6lXx9ODHGAhaL6bYQxYlsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3VXkfa28djrpizcTZMv0ZRu+V55VChv5tIUDQ0UVTiQ=;
 b=PLjyZn66VEUTXTyfWiqp6Ig3dPC1GfJDQJyBgrUHKANnb3+9YmZvFO13Elr7kjpYSvSCT1pbaYJhnrTAWRmuCxB7UWkSmNQVZsoGEF88dB84s2jlSTFWhPCx7KFIb55gu79JSlwHg9z08A4W6DkLyN7jA61mpG0FoaNZ8yCk592GL5f3L608TtWZKpLjYJ1KtplfCkvFU6dXqzQCNdPsYa9y4CkqxQkxtj6Boj3/NQtSlOfPzmro+ZMTfdjuwa9LHThHt3dACEdGTEyr2EShSFPIItabyeZYszIwBaygQxoE4hFOJ2Ee1x/2HIp5j9baCV4qlPP7pTe+WyxZiAjfPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3VXkfa28djrpizcTZMv0ZRu+V55VChv5tIUDQ0UVTiQ=;
 b=Wyq3DxTlWDr8kVIPCOy5tp+WzU50NXBLpwljc6ZSAcQa0EcaEK5xPUSqvYF2HPYqRi2R9k2Lxtf83QTn2WM3oE+jz/KT3koVAWXciewYa6Gc0UN4RGNkwAQD6Dihj54Z73IKSc27PEIVOMgUFGoECf3o1FVeWQnPDlZzxz7+6ls=
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by CH3PR12MB8726.namprd12.prod.outlook.com
 (2603:10b6:610:17b::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sat, 12 Dec
 2026 19:01:09 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Sat, 12 Dec 2026
 19:01:09 +0000
From: "Vallem, Praneeth" <Praneeth.Vallem@amd.com>
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Kuehling, Felix" <Felix.Kuehling@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Koenig, Christian" <Christian.Koenig@amd.com>,
 "Yang, Philip" <Philip.Yang@amd.com>, "Averineni, Sai Ankith"
 <SaiAnkith.Averineni@amd.com>
Subject: [PATCH 6/6] drm/amdkfd: DMA map an MMIO_REMAP BO on its own GPU too
Thread-Topic: [PATCH 6/6] drm/amdkfd: DMA map an MMIO_REMAP BO on its own GPU
 too
Thread-Index: AQHdimsk3Dxe2q5gNkml3CnMDXsQzw==
Date: Sat, 12 Dec 2026 19:01:07 +0000
Message-ID: <c153d4578f822d0d84fc62d30745d515281b4b65.1797102002.git.praneeth.vallem@amd.com>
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
x-ms-office365-filtering-correlation-id: d4efcb4f-132f-4100-775d-08df588248b9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|261009223027099003|38070700021|22082099003|18002099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info: ah5zCi15NUZXD7cqU4aic2tlgFlnFC0bQ4YhIqK5ADj8Zk16j8FvLObd8+OFCc0qcv6LDQfDWfGO7vQIpS2ooXHwxRMzrCc5UklSXnQ8Aa08LgWRFBqfscZnDSK1yil4YN3hSLwL8alxa01oqNOzEaALW7IDOtu2u6ifUCBj4i9tEEolZFcFwO9jlGEjaL7vOLueJtFBkQLzivB2w95GVCZV4SbPI5QIMTcYzjXx78j9YfBumYPle+HRqZCMW+7xFL00/O48ppsr+oVDiTxd9WLv7BHKQ0MK4T3KK0Vbn7jrYxFqRg5H2LYmRmCAlIqQxzWxYvxKSdV27l6tNMqI8vhOIYLdRvI7Uq/zt0gAqKZjyQjyARB0wCyGO7cbktkwDlRPVnwBkF9KnvwIHIg8eqGosX2ZJYVjFqdUkJcSyTuXaUewN7gkz7pEnwQvfwxTB+HpvaCkjLPLMiZiqm8H7ftohb8g7Xa6vevdP6g5s2vrSBrYD6iLjhXdQOyJ1CQD9BPaXkJbyZlcvg8ymUYV4mb/uHRH54fX9eUxBqibU/KucUXW4g+s9pJUh5E0cCAc8qVSNiyxvwpxyYrI1B6MG4JKBsmks7W7A5G+hOHzr1WrsLhoXF499Uxu0bBP7MGE0Tqm843cBqboqxRjcXelgbjGhJQSZFPFyKGilf1SbJ0loMBo2iJ9OnX8hM8C6USEw+vaMR0mGfcIst0chQBPOmGErV9xlgkP46xnNqJNM5s=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(261009223027099003)(38070700021)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?b0R1Yk94MGlLejRyaWI5OGpkK3o2WFBnUWxIMDdPM0k3cDlUcEVFVENheU54?=
 =?utf-8?B?Q0lJK3BSRkF0Y3BuWjd5OVdOZlRlVVFZVmx0NTBwYlBmbm96Mm8wdWdKOTF4?=
 =?utf-8?B?WXJpSTZFOXBaUE5XMlpMVnp5STU1b1pZQUdQeWx3WitIc1pLemFFUXFZdEZx?=
 =?utf-8?B?eTNPZXhXVytrTEd4d3dZc0NJTjJyQS9MY0puaFZLRG95MUhXR3dKZUxFc213?=
 =?utf-8?B?NXJkMHlxOFpqSDk5OWJMR3liVFVjckpsUndFUFJ1bTNUWGZ0OHlBakNKQzEv?=
 =?utf-8?B?ci8zZmlMa3Z2aGwzNjRYKzJqQSt0R2RiU2lyeU5lQUVPanFIWHc3VTJhOFE1?=
 =?utf-8?B?Ni8wb1ZIVGJUNFFkTmZWNk5taWtCbzFVMnRJZXRWK3NRRXVJbFRKM0YyMXo2?=
 =?utf-8?B?NXRXTWZHQXJVaUVScXkveFRPejlxR08vYi9OKzJTdmZra2c4TlgreCtTclh2?=
 =?utf-8?B?aFM0NWhKWi9wSWs1eERCSndQTDJxUmt3c0UxME9hQnpxdDVMNno0bFhBSXgy?=
 =?utf-8?B?MTBPaWZkTjI4VStnL3B4MVl3QkdPU0U4a3JxMmRZNkRwQkU2bVJKK1JBY0JX?=
 =?utf-8?B?bVZIK25MSmluQTBtWmZPRHcxdmY1ZTZGM3M4UGZzSjY3d1d0cVZ3TE1mTU9u?=
 =?utf-8?B?aGVxWXVrMWZGOS9ocklpMzFnbDJEM3N4YmZYQkhzdnFnK2l1TXZhQkducHdQ?=
 =?utf-8?B?TjQ3OWs2bHFZVUsvOG41d3FsckwrOStwVkg3RE11Zm16Ynh3WHQ4Wk9DNWR6?=
 =?utf-8?B?Njk1d2hER2FTdEdWZGZBRG1PdDM3M0Y5dURSekVFRTJpaC95ejJrSU9mVm8x?=
 =?utf-8?B?OFpQWCtEbThIOW5rN1gxRGNuYk4xTlFOZFZUc01NY0pWdGduME9FVm5mS0Vw?=
 =?utf-8?B?ZVNPWTNueFNqU0VoUC9lQnJ1Q3d3U2hvVUZqeE1KOTUwSTV1OEp4a2pQQysy?=
 =?utf-8?B?bVpNNnZiRVBJdXJhbVpWUVhrWUxNNCttMEw1N0tWWmxNS1k4UmJOS3Y1NURM?=
 =?utf-8?B?ZGRHWVVzVUhycFVhQlFJbUZSSCtlQTVpSys0Mm9ITWFBQkFHdjRSOEN5T2NX?=
 =?utf-8?B?eFhidy9mamRhRDRnQkJHVWpKOUorMFIvakFEWFAzalhSa0VLMHZMVVp3RWRy?=
 =?utf-8?B?Y0RSRVI0OFhkSVRWaUhVcERJeEJRYlNZd05UMkpTUCt3bWpKdmM0b09HYS90?=
 =?utf-8?B?dVZoMlRTLzFrZXp1bUZ4Nm05TjZyOFdRaFVXMEd5bWFMTFdPdURWQlpKVUxJ?=
 =?utf-8?B?Z0lDendzYVJmd0gweXBHMEZxOFVQWFlacUM3TThPVE5DeElnejNwYVZtQ3dY?=
 =?utf-8?B?N09jdlFVMGg1ei8wUUt3MnhiN2duWmlhTzhuNERabUFJQnBRbWdEM09RMjM2?=
 =?utf-8?B?anNkWmdOeVVUVHRyeVhTRXorNFFzOFFNMUQzK3hXWm1yTFd6blhFQ0lUVzgy?=
 =?utf-8?B?UUI0ZDhIbDA3Yzl5VkNKRVdlb00rSk4zMTJDOXJFVHdkUnAxSWZxUXpUN0pS?=
 =?utf-8?B?Q2VTbGM3MW00cEUrU1haNGVyanAzYVpBQm1ZM2VKcmdYd25DNjZpN045bTZ0?=
 =?utf-8?B?SXNLbEo0OVZFQzdLSldZOVhPVWwyYk9MMjE2MnlWbkxVRkQyUXNWemtQbUts?=
 =?utf-8?B?NjNCb0hKdWtUZE95ZmJLRnRGWW83RExvbTNUUlo3cm9Ca1RtTzN1U0lHOVRZ?=
 =?utf-8?B?R1BURzY2V051UUxzbml4bDB1NTVqKzJMT3J1VDZLTXpNT2NISjhmWDVidW9S?=
 =?utf-8?B?eWVUN2FjWW8zUENzYW1YczkzT0ROeEVyZ05HdWxLd0lFUG9GTER2cHhUL0Q1?=
 =?utf-8?B?dzN4NmxFYjg0YUVNMnh3OHI1S0N1YjJjQ0FMSWN4ZUd4L1Y0UUpTN3RsWXd0?=
 =?utf-8?B?cmRRRXR2VituS3A2U2YzVjJjNC9sVVJQL1BNVUNmQi9MMFlDMmJwb2RsSUF1?=
 =?utf-8?B?ZHhTejloeUxxUitpeXlmR0FMRUUyMUZDLzRKcTFJV0ViQUNYSWEvNHMra2pl?=
 =?utf-8?B?eUpVVFhZMjNZUnB2WE10VUxzWkVoaHZodFV5K05SWWZ0MlZFaThnZkgvOFVN?=
 =?utf-8?B?YmZyUGN1Z1VkdDRXR2RsSldNNGFhNmRIMnpnd3lsbnN1QjRqc2lrWEtmRm1p?=
 =?utf-8?B?Z3c2ZHBVdFpUVGhERGJ2SXdMdGhvZnhjc0Y4K1JvRjNyRXZKdExBeEwrM1pZ?=
 =?utf-8?B?Vmt2QnZYaU5uc3BJRk5oUU9TRXUwTFA0Q0Z6TThscXZMRW9ZYTluT3MwaSta?=
 =?utf-8?B?bmdWZDFJMmJoNHpKTVFxZktpZkNLVWlzck1TWTcxaEZqZ2NQek9WUVNOSXJa?=
 =?utf-8?Q?YqzAMtbw0TTH6E8Vyw?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d4efcb4f-132f-4100-775d-08df588248b9
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Dec 2026 19:01:07.2218 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: wj1FZbhhZAFZPt6PfQB6Mg2Lv1U05BMvnsn1MoP13ns5vYApTv9WpSur05vC4MFf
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

a2ZkX21lbV9hdHRhY2goKSBrZWVwcyBhbiBNTUlPX1JFTUFQIEJPIG9uIGl0cyBvd24gR1BVIG91
dCBvZiB0aGUKImxvY2FsIEdQVSIgY29uZGl0aW9uIHNvIHRoYXQgaXQgdGFrZXMgdGhlIEtGRF9N
RU1fQVRUX1NHIHBhdGgsIHdoaWNoCkRNQSBtYXBzIHRoZSByZW1hcCBwYWdlIHdpdGggZG1hX21h
cF9yZXNvdXJjZSgpLiBrZmRfbWVtX2RtYW1hcF9zZ19ibygpCmRvY3VtZW50cyB3aHk6IEdQVSBh
Y2Nlc3MgdG8gTU1JTyBnb2VzIHRocm91Z2ggdGhlIFBDSWUgcm9vdCBjb21wbGV4LApzbyBpdCBu
ZWVkcyBhIERNQSBtYXBwaW5nIHdoZXRoZXIgb3Igbm90IHRoZSBHUFUgb3ducyB0aGUgcGFnZS4g
VGhlIEdUVApyZXVzZSBjb25kaXRpb24gYWRkZWQgbGF0ZXIgbWF0Y2hlcyBmaXJzdCwgdGhvdWdo
OiBLRkQgYWxsb2NhdGVzCk1NSU9fUkVNQVAgQk9zIGluIHRoZSBHVFQgZG9tYWluIGFuZCByZXVz
ZV9kbWFtYXAoYWRldiwgYWRldikgaXMgYWx3YXlzCnRydWUsIHNvIHRoZSBCTyBpcyBhdHRhY2hl
ZCBhcyBLRkRfTUVNX0FUVF9TSEFSRUQgYW5kIHRoZSBHUFUgcGFnZSB0YWJsZQpnZXRzIHRoZSB1
bm1hcHBlZCBwaHlzaWNhbCBhZGRyZXNzIG9mIHRoZSByZW1hcCBwYWdlIGZyb20KY3JlYXRlX3Nn
X3RhYmxlKCkuIFRoZSBzYW1lIGhhcHBlbnMgb24gYSBwZWVyIEdQVSBpbiB0aGUgc2FtZSBJT01N
VQpncm91cCBvciB3aXRoIFJBTSBkaXJlY3RseSBtYXBwZWQuIFRoZSBST0NtIHJ1bnRpbWUgbWFw
cyB0aGUgSERQIGZsdXNoCnBhZ2Ugb2YgZWFjaCBHUFUgb24gdGhhdCBHUFUgKGFuZCBvbiBpdHMg
cGVlcnMpIGluIGV2ZXJ5IHByb2Nlc3MsIG9uCkdQVXMgdGhhdCBoYXZlIGEgcmVtYXAgcGFnZS4K
CldpdGggdGhlIElPTU1VIGluIHRyYW5zbGF0ZWQgbW9kZSB0aGUgR1BVIHRoZW4gYWNjZXNzZXMg
YW4gYWRkcmVzcyB0aGF0CnRoZSBJT01NVSBkb2VzIG5vdCBtYXAgdG8gdGhlIHJlbWFwIHBhZ2Us
IHNvIEhEUCBmbHVzaGVzIHRocm91Z2ggaXQgY2FuCmZhdWx0IG9yIGhhdmUgbm8gZWZmZWN0LiBU
aGlzIGZvbGxvd3MgZnJvbSB0aGUgY29kZSBhbmQgdGhlIGNvbW1lbnQ7IGl0CmhhcyBub3QgYmVl
biBydW4gd2l0aCBhIHRyYW5zbGF0aW5nIElPTU1VLgoKS2VlcCBNTUlPX1JFTUFQIEJPcyBvdXQg
b2YgdGhlIEdUVCByZXVzZSBjb25kaXRpb24sIGFzIHRoZSBmaXJzdApjb25kaXRpb24gYWxyZWFk
eSBkb2VzLCBzbyB0aGV5IGFsd2F5cyB0YWtlIHRoZSBLRkRfTUVNX0FUVF9TRyBwYXRoLgpUaGUg
RE1BIG1hcHBpbmcgQk8gb2YgdGhhdCBwYXRoIGlzIGNyZWF0ZWQgd2l0aG91dCB0aGUgY2FjaGlu
ZyBmbGFncwpvZiB0aGUgb3JpZ2luYWwgQk8sIHdoaWNoIHdvdWxkIG1ha2UgdGhlIG93bi1HUFUg
cmVtYXAgcGFnZSBNVFlQRV9OQwppbnN0ZWFkIG9mIE1UWVBFX1VDIG9uIEdDIDkuMCB0byA5LjQu
MiwgMTAgYW5kIDExICh0aGUgcnVudGltZQphbGxvY2F0ZXMgaXQgQ09IRVJFTlQpLCBzbyBsZXQg
Y3JlYXRlX2RtYW1hcF9zZ19ibygpIGNvcHkgQ09IRVJFTlQsCkVYVF9DT0hFUkVOVCBhbmQgVU5D
QUNIRUQgZnJvbSBhbiBNTUlPX1JFTUFQIEJPLiBUaGlzIGFsc28gbWFwcyB0aGUKcmVtYXAgcGFn
ZSBvZiBhIHBlZXIgdGhhdCBkb2VzIG5vdCBzaGFyZSB0aGUgRE1BIG1hcHBpbmcgYXMgTVRZUEVf
VUMKaW5zdGVhZCBvZiBNVFlQRV9OQyBvbiB0aG9zZSBHUFVzLiBXaXRob3V0IElPTU1VIHRyYW5z
bGF0aW9uCmRtYV9tYXBfcmVzb3VyY2UoKSByZXR1cm5zIHRoZSBzYW1lIGFkZHJlc3MsIHNvIHRo
ZSBwYWdlIHRhYmxlIGVudHJ5Cm9mIHRoZSBvd24tR1BVIG1hcHBpbmcgc3RheXMgdGhlIHNhbWU7
IHRoZSBhdHRhY2htZW50IG5vdyBoYXMgaXRzIG93bgpTRyBCTyBhbmQgRE1BIG1hcHBpbmcuCgpG
aXhlczogNWQ0NGE3NjZmNzBkICgiZHJtL2FtZGtmZDogU2hhcmUgdGhlIG9yaWdpbmFsIEJPIGZv
ciBHVFQgbWFwcGluZyIpCkNvLWRldmVsb3BlZC1ieTogU2FpIEFua2l0aCBBdmVyaW5lbmkgPFNh
aUFua2l0aC5BdmVyaW5lbmlAYW1kLmNvbT4KU2lnbmVkLW9mZi1ieTogU2FpIEFua2l0aCBBdmVy
aW5lbmkgPFNhaUFua2l0aC5BdmVyaW5lbmlAYW1kLmNvbT4KU2lnbmVkLW9mZi1ieTogUHJhbmVl
dGggVmFsbGVtIDxwcmFuZWV0aC52YWxsZW1AYW1kLmNvbT4KLS0tCiAuLi4vZ3B1L2RybS9hbWQv
YW1kZ3B1L2FtZGdwdV9hbWRrZmRfZ3B1dm0uYyAgIHwgMTggKysrKysrKysrKysrKysrLS0tCiAx
IGZpbGUgY2hhbmdlZCwgMTUgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKCmRpZmYgLS1n
aXQgYS9kcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9hbWRncHVfYW1ka2ZkX2dwdXZtLmMgYi9k
cml2ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9hbWRncHVfYW1ka2ZkX2dwdXZtLmMKaW5kZXggOWFl
MmFjODgwNjcxLi5mNDUzM2UyZWJhNTUgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvZ3B1L2RybS9hbWQv
YW1kZ3B1L2FtZGdwdV9hbWRrZmRfZ3B1dm0uYworKysgYi9kcml2ZXJzL2dwdS9kcm0vYW1kL2Ft
ZGdwdS9hbWRncHVfYW1ka2ZkX2dwdXZtLmMKQEAgLTM1Myw2ICszNTMsMTMgQEAgY3JlYXRlX2Rt
YW1hcF9zZ19ibyhzdHJ1Y3QgYW1kZ3B1X2RldmljZSAqYWRldiwKIAlpZiAobWVtLT5hbGxvY19m
bGFncyAmIEtGRF9JT0NfQUxMT0NfTUVNX0ZMQUdTX1VTRVJQVFIpCiAJCWZsYWdzIHw9IG1lbS0+
Ym8tPmZsYWdzICYgKEFNREdQVV9HRU1fQ1JFQVRFX0NPSEVSRU5UIHwKIAkJCQkJQU1ER1BVX0dF
TV9DUkVBVEVfVU5DQUNIRUQpOworCS8qIFRoZSBNTUlPIHJlbWFwIHBhZ2UgaG9sZHMgcmVnaXN0
ZXJzOiBrZWVwIHRoZSBjYWNoaW5nIGZsYWdzIHRoZQorCSAqIHJ1bnRpbWUgYXNrZWQgZm9yLCB0
aGV5IHNlbGVjdCB0aGUgTVRZUEUgb2YgdGhlIG1hcHBpbmcuCisJICovCisJaWYgKG1lbS0+YWxs
b2NfZmxhZ3MgJiBLRkRfSU9DX0FMTE9DX01FTV9GTEFHU19NTUlPX1JFTUFQKQorCQlmbGFncyB8
PSBtZW0tPmJvLT5mbGFncyAmIChBTURHUFVfR0VNX0NSRUFURV9DT0hFUkVOVCB8CisJCQkJCSAg
IEFNREdQVV9HRU1fQ1JFQVRFX0VYVF9DT0hFUkVOVCB8CisJCQkJCSAgIEFNREdQVV9HRU1fQ1JF
QVRFX1VOQ0FDSEVEKTsKIAogCXJldCA9IGFtZGdwdV9nZW1fb2JqZWN0X2NyZWF0ZShhZGV2LCBt
ZW0tPmJvLT50Ym8uYmFzZS5zaXplLCAxLAogCQkJQU1ER1BVX0dFTV9ET01BSU5fQ1BVLCBBTURH
UFVfR0VNX0NSRUFURV9QUkVFTVBUSUJMRSB8IGZsYWdzLApAQCAtOTI3LDExICs5MzQsMTYgQEAg
c3RhdGljIGludCBrZmRfbWVtX2F0dGFjaChzdHJ1Y3QgYW1kZ3B1X2RldmljZSAqYWRldiwgc3Ry
dWN0IGtnZF9tZW0gKm1lbSwKIAogCQlpZiAoKGFkZXYgPT0gYm9fYWRldiAmJiAhKG1lbS0+YWxs
b2NfZmxhZ3MgJiBLRkRfSU9DX0FMTE9DX01FTV9GTEFHU19NTUlPX1JFTUFQKSkgfHwKIAkJICAg
IChhbWRncHVfdHRtX3R0X2dldF91c2VybW0obWVtLT5iby0+dGJvLnR0bSkgJiYgcmV1c2VfZG1h
bWFwKGFkZXYsIGJvX2FkZXYpKSB8fAotCQkgICAgKG1lbS0+ZG9tYWluID09IEFNREdQVV9HRU1f
RE9NQUlOX0dUVCAmJiByZXVzZV9kbWFtYXAoYWRldiwgYm9fYWRldikpIHx8CisJCSAgICAobWVt
LT5kb21haW4gPT0gQU1ER1BVX0dFTV9ET01BSU5fR1RUICYmCisJCSAgICAgIShtZW0tPmFsbG9j
X2ZsYWdzICYgS0ZEX0lPQ19BTExPQ19NRU1fRkxBR1NfTU1JT19SRU1BUCkgJiYKKwkJICAgICBy
ZXVzZV9kbWFtYXAoYWRldiwgYm9fYWRldikpIHx8CiAJCSAgICBzYW1lX2hpdmUpIHsKIAkJCS8q
IE1hcHBpbmdzIG9uIHRoZSBsb2NhbCBHUFUsIG9yIFZSQU0gbWFwcGluZ3MgaW4gdGhlCi0JCQkg
KiBsb2NhbCBoaXZlLCBvciB1c2VycHRyLCBvciBHVFQgbWFwcGluZyBjYW4gcmV1c2UgZG1hIG1h
cAotCQkJICogYWRkcmVzcyBzcGFjZSBzaGFyZSB0aGUgb3JpZ2luYWwgQk8KKwkJCSAqIGxvY2Fs
IGhpdmUsIG9yIHVzZXJwdHIgb3IgR1RUIG1hcHBpbmdzIHRoYXQgY2FuIHJldXNlIHRoZQorCQkJ
ICogRE1BIG1hcHBpbmcgc2hhcmUgdGhlIG9yaWdpbmFsIEJPLiBNTUlPX1JFTUFQIEJPcworCQkJ
ICogbmV2ZXIgc2hhcmUgaXQ6IHRoZWlyIFNHIHRhYmxlIGhvbGRzIHRoZSBidXMgYWRkcmVzcwor
CQkJICogb2YgdGhlIHJlbWFwIHBhZ2UsIHdoaWNoIG11c3QgYmUgRE1BIG1hcHBlZCBmb3IgZXZl
cnkKKwkJCSAqIEdQVSBpbmNsdWRpbmcgdGhlIG93bmVyLCBzZWUga2ZkX21lbV9kbWFtYXBfc2df
Ym8oKS4KIAkJCSAqLwogCQkJYXR0YWNobWVudFtpXS0+dHlwZSA9IEtGRF9NRU1fQVRUX1NIQVJF
RDsKIAkJCWJvW2ldID0gbWVtLT5ibzsKLS0gCjIuNDMuMAoK
