Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C945E606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 15:37:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1DetxnbK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60F1A10E88F;
	Mon, 14 Dec 2026 15:37:21 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012008.outbound.protection.outlook.com [52.101.48.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DCAA010E88F
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 15:37:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vQ+PJ8pxht8Qccs73CEbsqAlfAFdJrVGEimurYYdiN2xxIYw3x3R8fj0AnxFWmeuAZp6gLKc801RQMDV/sLtJw5B8dpchiCTAMOdPgB81oK0+uAcaswue45vhed7rr7+LVSabJ1CPug0Op1icYc/qd0HKsxpizxn41rFARhFw32AI6UvY6Aux/vZAfpvBg79H4PprlwzguFCSjZcmQAOmiRgJbL99NIBiSGPolLqcE6RD5jj/LWYQAxGPd73gm+fPYlCdZbR7M3jWh2rr6evobXdiZefT9KKaWOwZaAbNM9DkvIEJzdqoy0Kk32TY1RcE4NNPMqh27+vap+NR31ZNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jrdfi5TwIH1QigmrPTdUCmBzNDwaDMLGWT61EAQMfS0=;
 b=qiD5giu/UdumCqHXFvG6lr2zhajdtph9nsscQo3riLQ8fbESBBCNiiy3lVca1Z4ll1yMKNPgPYyADPs+EzQCgDKCASt++t1NUmhU3UdvBELANr/PR3SJmYYBsFlZrAkRzi7q8g3o2XVA3ouJ9TI0T2d3m0C22b9UJoYrTinGrCRdr38Uf3q2Bzw+gnFzHOp/7j6mL+SRIKuKyxO8BJWJddCYBdyqj9Y4EKv5C/au7zrtYN6d3OuxncGdWcymkABHEbaR7fn9WAexkCznIGeOZnEiMDRZZGLkoG6QVkuGZscQ9YmJPdp9VQH04MuuN7xiebT7sXbY0BJLQwgvHQlkbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jrdfi5TwIH1QigmrPTdUCmBzNDwaDMLGWT61EAQMfS0=;
 b=1DetxnbKR6Mea4GTXtC2W3f9rd056ZH0qx6ies8Dwtajqq70mWG2JGgh7MT66YPgk7Sah/Bv0lRuttwZIWiaC8KkResxyzGBBlOBcXN12UUZma7a5kP3SQOHfUo6dwajEkqy8QhNZ2XG64AGRdenBKC3VRmZrng91c1Dtmknxww=
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by DS5PPF922753E5F.namprd12.prod.outlook.com
 (2603:10b6:f:fc00::65a) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 15:37:03 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 15:37:03 +0000
From: "Vallem, Praneeth" <Praneeth.Vallem@amd.com>
To: "Koenig, Christian" <Christian.Koenig@amd.com>,
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Kuehling, Felix" <Felix.Kuehling@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Yang, Philip" <Philip.Yang@amd.com>,
 "Averineni, Sai Ankith" <SaiAnkith.Averineni@amd.com>, "SHANMUGAM,
 SRINIVASAN" <SRINIVASAN.SHANMUGAM@amd.com>
Subject: Re: [PATCH 6/6] drm/amdkfd: DMA map an MMIO_REMAP BO on its own GPU
 too
Thread-Topic: [PATCH 6/6] drm/amdkfd: DMA map an MMIO_REMAP BO on its own GPU
 too
Thread-Index: AQHdimsk3Dxe2q5gNkml3CnMDXsQz7dcXtGAgABOHIA=
Date: Mon, 14 Dec 2026 15:37:03 +0000
Message-ID: <179726258782.1907181.7841441077915620039@amd.com>
References: <cover.1797102002.git.praneeth.vallem@amd.com>
 <c153d4578f822d0d84fc62d30745d515281b4b65.1797102002.git.praneeth.vallem@amd.com>
 <e8a46d5b-a9c9-44d6-bd38-8217bb905bec@amd.com>
In-Reply-To: <e8a46d5b-a9c9-44d6-bd38-8217bb905bec@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV2PR12MB903269:EE_|DS5PPF922753E5F:EE_
x-ms-office365-filtering-correlation-id: fac45eb3-bf7e-4601-9d1d-08df59f81a5a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|56012099006|4143699003|38070700021|22082099003|18002099003|260925022911599003|260925021311599003|260925021911599003|261102123227099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info: 5mDlMBxx1XEBaPkqze67ZW2iE5tYRA35UdYIxi1rCKYOG05UoJ9ITa4Ix0OkuG6QH73s7N2uCC3/mcb2bA6aw1KPoREIRXPVM6BZQ+MJVXzkSsHWRgRS5eUIwVeccnTEnW4vwIuiuy3gCSHcbwCRs4PLwQwYFr/9tiN3JDkNNTGTrEpXQRasi3l1ZvP19uToF2QxZxQzcMRbMsKam5eGADsCLN/uOEf2yZtijz+b+En/qaTCoWo4vSC/DmP5ZYbIhnwTVLWBxRd7Mn57u4bCaxKZbE08uEiSo4YuEK6RtCi5ZBHr512K/Spd5lGgpT/CGjA24v4IMntdUNbvdLF7av4XgZhMhsEDNwvTDGYvqPZ7HBUhU3hEiWs2xjYVxFrTTYvSwjSoRhlfmDtrP3gQb/ybrL7+LoqrhoNDcJzfXO6zT84qxrzvx+EXjTKFDGRi3Gh35pLyPkVwcvHnikLLdp8wUhLPNRWgag7UHuveajKM2gXNCpA9Ra2aOl2hxmpJ3zKgsEM6rw3Fb4kcSzEqJ3GxHhVc21aEGtKn4uN7kvEMJ72tPhzVqq6gUcKUsW1mlyqeJYMiEoEAZXNdRPQfvBxIqxaaOHXs1ne2mampE4PxyEpBMqdjY5CFh2Sb6eLT8oe8bFmqsO84Pr58k5AGVEhgQg8d5rHfe3rpZOriuTtSIWPwanbnUreZN81zEnGJ
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(56012099006)(4143699003)(38070700021)(22082099003)(18002099003)(260925022911599003)(260925021311599003)(260925021911599003)(261102123227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?YlhGSmN2d2RLOENrOUNXenkrd2NLakk5K1J4dTZHVWR6azlUTWtyTnpCVXJh?=
 =?utf-8?B?SHdOV21iWEZzOG0vdUZaRXRoKzRTelZRYzdGb0JiT2p5d0huR1dIenhjOFpU?=
 =?utf-8?B?NEhFcGVMdHdtWWxiUk1lcTUxckM0dFFJemJOUFUwaXUwSElJaTRQYzJ6TWlQ?=
 =?utf-8?B?bmthM0FKTGZYRWhTY2NtTlRGVkdaSlJicGNQMmp1dmg5ajUvN2hCZnVPbHdv?=
 =?utf-8?B?SWVWV3ozV0IzZGhDTG92alRBZHpIajVaRm84Q2lmQkozM1JTVHgzU2VnRjdu?=
 =?utf-8?B?ZGhCb1RWdHM3Y2FSNXQ2MENWWlQzMkY4TGF0UlhnQUdnUS80bnVmNkJ3WDBB?=
 =?utf-8?B?RXZ1R25LOVhHdmlyTlhEMUVyWGRlQmpSRHR1cjZFL2F4ZHJwVWxqM09rWEth?=
 =?utf-8?B?NnkzR0hNbWlzQlBaQjlpdi91cTQ4cklpczVxbFBSQUdtWmZhVXZXdHc1OENl?=
 =?utf-8?B?d1RQWjJienZaZ0lWV3NpdnRiU2RlcmJHZFVoSjdyK1puR3NNUTU0NmlmMHJY?=
 =?utf-8?B?QnJIVWRmclp0SzRzaVBOU1lSWnBhR0tjVzdaWUhEOEYvdjdJSWZBTzRYdWc0?=
 =?utf-8?B?VEV4aWJSa25QcmdpcmhFZ0Njd1FNNHhkK2wvcGcrTi9Lcm50eXArbkxHS1NM?=
 =?utf-8?B?eDV2M0tQOVFUclRVbnI3Q1lKTVp3MmZ4Z2FPdFZPRmNRdHJUMGJtV3ZES2t3?=
 =?utf-8?B?T1FQckVSV2hEb0VKbnNqTHUzNE1FTEhBT1JuSWE2M1czQ0VWYTlQcnVCMm1U?=
 =?utf-8?B?cTVscGlRYm9vM1BjKzFOaDAvS1A3eHBiOURET1FFK3BsRXdmU01xN2QybFN4?=
 =?utf-8?B?TVMvM3MrdjF3aVJ0ekdxQjRjYStJc3B1ZVQwVWdOd3FpcTNzUGJabjZPb3RV?=
 =?utf-8?B?TkZhRDQ2aW1EZGMyZzUyMnlZSHFPNDl0b0M5bFhmdStjVlBtbFRMZ1l4d2Jy?=
 =?utf-8?B?OGRxdjlGNVBPUDlzZ3RKSEkwQW80ZlJ4RDVIK0UrSHVxVnA2R1lGTTUxeitV?=
 =?utf-8?B?eGpnNlFET3pNL25Ib1pPa1pjUXB4Zjd4ejlQWEVqdjdBaFZram5DWUR5cGJ1?=
 =?utf-8?B?RjgvSWFLT1VpMERTdVNPTE51bFdhMWh3bjVSSlF0QVVUMmcvM3BjejFRVGJM?=
 =?utf-8?B?M0hjMC9hK0wxTG95UkxaNm9mYUc2bXVOdWhRdHRqSlhNYlhSYmE3NFpoWHc1?=
 =?utf-8?B?Zk9vYzViaTJaYUZhd0thS2ErZ2R4eGlTZXdLbDZLT3p2Y2txR1ROOWxJYUZC?=
 =?utf-8?B?U3I0SzlYYmtWaVJVSHhmQXpMN09sNFdpaExCZStWdHUxYmxsRjVyMTFrMmFQ?=
 =?utf-8?B?Z2libHB0UHIrbVRsV2Yrb0J3RHdldjJrdzdkcG5XQy9kU2YrUDJwQjNuN3Bp?=
 =?utf-8?B?VXlXZnBveEJ4dGtFSXpuUXBnTlRRZFBWMlBFVVlmZUs4OFdiQjRpL2FadXhF?=
 =?utf-8?B?L0swT1ZOVFRCdUk0ZURuQnFPMkxwUHBQZWVWc3FJalM2V3JwTkwvUCtwUGs0?=
 =?utf-8?B?VVIzVU9BUUNUM0Jmc0lDeitSRWErdXZmL25UNTNWcE9WUG4yM3RITFJrNzZR?=
 =?utf-8?B?NnZ0azlrTktORTJwc3VmUFYzMGRzOWRjdUVhTGZKUU5NUnRqVldpTXRIQXZ1?=
 =?utf-8?B?RGZ2RTFoRzF6Y2ZZS3RlZlpOQmtMaFFtUUJjQXV6VXp2cEJlNk1obGNuZmFa?=
 =?utf-8?B?bGdNcUpqc2lXb3dteU54TU5pSExoQUhkM1BDejhFVjNMN0FlaTZpWEtGS1px?=
 =?utf-8?B?Nmpid3A2N0h3WFVFU0R2RWoxdjBrU0NSaW9haW9XeXlhS0tCSHQ5aS9EM1c4?=
 =?utf-8?B?R3E1WkNzYVFlSUxWODFRK3dwRHcrQm9xbzU4QXgrSyswTTFISWhhTkVwaW5r?=
 =?utf-8?B?bTg2Q2pVR0tuci9UZGw1RjI3OVUrOXNHVThlblJZbzFwcTNuVjBJbFlhSFN4?=
 =?utf-8?B?RStXVjNydU9pSDg5UjgzQmk3VUcxWDRBMkhMY3dHOGNDdXQxSHNsYWkwMThI?=
 =?utf-8?B?UUptdFp2bU5QVHRYQmUwM2o2bjNwSTBhaFlLenRlcURJOEZDMDRxVVVlUjls?=
 =?utf-8?B?RjhCTlhCM1JsTjQ0cEh3SGthVkRMaCtZalVMZmZKZzJUNThCUGFHNThxVmNT?=
 =?utf-8?B?VVNzN00wcm1IVkViejNCWVhGY1o3NjNQYjI1OU91NlJkRDBKYi81ajNSKzdD?=
 =?utf-8?B?d09rM1BSMlpJUzRHandaRzlKZ3ZjOFFSOU5ZcFJqeEFlMUdlblVhZGR0djRk?=
 =?utf-8?B?V2NucXlTYVl0dE5rRW14aDdHREw3TnRSTUFnbmVnSVAyd1poaWdKVWRReXBO?=
 =?utf-8?Q?uhmJFBiL8d9guDuTSB?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <AD2F20D9AE2EA746A340DA5CBB7AC728@namprd12.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fac45eb3-bf7e-4601-9d1d-08df59f81a5a
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 15:37:03.8377 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: IagDRW+vQCTbe90/0rBaAdeBi2QSsZ5KPkKY5e3KTo4ApyLHjDyqYXxG1n2v+WH+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPF922753E5F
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQ2hyaXN0aWFuLA0KDQpJIGRyb3BwZWQgdGhpcyBwYXRjaCBmcm9tIHRoZSBzZXJpZXMgaW4g
djMuIFRoZSBjdXJyZW50IHZlcnNpb24gaXMgdjQ6DQpodHRwczovL2xvcmUua2VybmVsLm9yZy9h
bWQtZ2Z4L2NvdmVyLjE3OTcxNDM1MzAuZ2l0LnByYW5lZXRoLnZhbGxlbUBhbWQuY29tLw0KDQpU
aGFua3MsDQpQcmFuZWV0aA0K
