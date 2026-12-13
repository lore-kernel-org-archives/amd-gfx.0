Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A91FE606A325
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 01:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PhLPwpwm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 48CF910F1B7;
	Sun, 13 Dec 2026 01:56:01 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010029.outbound.protection.outlook.com
 [40.93.198.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2445210F09D
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 01:55:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q0HQwcWm2iIOF7kX7rPzF33M03V1GQrHLfkpFj+bGFRPMpJZf8IA2rd4Uq9BbKrE43IayXTlVX8cqE1rhWOG+M/moy7WNcraNfG215ET8LScxIQeGI6H/Lual/BBbzI2jBz7IngVD+g4sBME3p/Qq3cF2YxdYmrOXgTRAMCWJnh1a+gtwAQ3nTM7hoH3lTe9JMCGU2gvIIkgAaxYGpuA2/cO2N0xQH+TaZ7ypZ4t3SfclhMxDCtCkqCeXwi/Sw26kPHquqQOxBGmyATdB+vxG2aaL99nlVzjTVCMNwiqRdtAXbZEqUJekIUlxzoKltgXG2PuCEzZ22cm5niLcfrvDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eXlqNS4JwU/2kMH9DqEu9SHYqOHXPivcZBvdXq4Yzvc=;
 b=wtk/fWuLWNXQ6mGRoNmAgnBN9+6MTbiwi0M/ey3s6TFHlJC05tMtvBBs5JoPXhkj2t3utZLLzayGiNRCynNgCgPDgU4wbbW3wedvuS3RRug3Ur7mkoz72z6ZU7VzgW2YoFbuFpl4SNOe8FEmNTAZNFEakebD9JS2xlqAtWSvTooo4YgrVGC/LeSC3LXqlTxQMjqK4AnODFhHsSASB2yEmBs4UAT2Q4Z5SNRVZg87AbwQElZ0gPAdZh0uPi1QW9peSgwNhrU8++8ddhIHzXP8Q94n/KtvnsUbFIGoSBuYSyQath6gc71Sr6M76KFAT7Fd5M0NYj+lnWqL14H5aTFAiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eXlqNS4JwU/2kMH9DqEu9SHYqOHXPivcZBvdXq4Yzvc=;
 b=PhLPwpwmq51Sn0ug15zkdqe0iY29GNrmgLDYBPAHWCsUsthhqEkAxgum7brOtFveVJXRcJ2Vzji1HpMRVDQ7Qxp/1G8jjMN95scPFAbE45lwt+Jbh4maUVl9rliuH5aEtqAtiPJiQFm7tsnuqaqla1BxDMcd8cT9MdQ2v/oC02M=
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
Subject: [PATCH v3 3/5] drm/amdkfd: reject AQL_QUEUE_MEM for DOORBELL and
 MMIO_REMAP BOs
Thread-Topic: [PATCH v3 3/5] drm/amdkfd: reject AQL_QUEUE_MEM for DOORBELL and
 MMIO_REMAP BOs
Thread-Index: AQHdiqUSPoFOxXDQkE+2qM27QuHttg==
Date: Sun, 13 Dec 2026 01:55:47 +0000
Message-ID: <6a6f3ebf000f5f9f0bdbed5f86f2f19d917f40b0.1797115442.git.praneeth.vallem@amd.com>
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
x-ms-office365-filtering-correlation-id: e98850c1-269e-4ade-b0bb-08df58bc34df
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|38070700021|261026121527099003|261026140227099003|261021123027099003|261022075727099003|261009221227099003|261021121427099003|261022105027099003|261009223027099003|261021135927099003|261102123227099003|261028144727099003|10067099003|56012099006|11063799006;
x-microsoft-antispam-message-info: sv5AF+u0MfsxhhUp2yaiuWLzQHYP3qB9V22P4Rk5HExrm/34YZGWpuwrn6nXmcHoQn6Eax63N5xvxpi49eD/iKkP0b7cN0pB1cO2AM0TzCwLcQIAe6nfx4lHLmuyhXx55Qhw9EPBcu1w6D3MRHjZFehxx/z96vE64+Oep5JtdK96RgVRDWNboLhYSaygsvF6uUaQvLl10UzR36fuGmwSWnobXvfKmCX7zPy8sTWq1eTshWZstsUwxZf5SxEkVnKbkesy5Ae6Bsl1adzVjAUCOGb6kWDNoBqbwpUC+Kq8OKuRUQ71bVbOueczri7xLBnf8nOV0teFcXMkkdGnFpQnQEo0exvVOeo0LchGgdwHjtfiK2G9OAO9M/zWdOx5x5ZgSe67k8bQ9ZqHD5fMK+XFWl4oF77XyNwI4kr4YwYkCeUOTfWCFHZLTj/ilfsWOdPdT+iHRHsz890G93opv3zHW1eyvValR6QZv0NjH0mXQabj/EYkJD2IzaA4Anbcvw3QZTl4N1HRs+UN6jJivaO303MMPblCcf8ynWrCgXpWM2Dzkm5bNfTTFjefCevGheIimgwuT9v+4cEsmI2B/RqNjzAJ6ap0H+jDaaJQx6yk1etxBo2SG5c4kL98AEYZFqf7C/sn5psNuIDf03nMU17tW0LviGiB5hduxppP5fjvE8Z0D228ciOJpi8aG4BIa7vdk2cJdy35Al067Mgpvxui8Tu9nUb4+U4/SpJcofU5BwQ=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(38070700021)(261026121527099003)(261026140227099003)(261021123027099003)(261022075727099003)(261009221227099003)(261021121427099003)(261022105027099003)(261009223027099003)(261021135927099003)(261102123227099003)(261028144727099003)(10067099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RDlhdWh6MzRTb2YwSDN0YllSVEhmTmw0TGt5NGI0c2JlSmFSWS8ra0tvWFRE?=
 =?utf-8?B?VUtrbTIwc0t6L2dTV1NSUUFVY202cmNyVmQ4R1VxNVh1eXJOWDN2VHRRbjVr?=
 =?utf-8?B?cHRPOU5ENCtSTDZCSXNEU2Y5SWJoTFBrNEtNWld6MzBqMldNRHlaOWVXclZU?=
 =?utf-8?B?bGFVQ2pKdkJLVmRrVG03Y2FMSHVFT3R5b3ljUzU1NHRCRVFwRldMRWI1bzBZ?=
 =?utf-8?B?ckRxcXkrTlI5RGZ3dzk1cTdXV3pyUFNQTlVGQzlDVUp6Y2Z4NkZjWmlkdjll?=
 =?utf-8?B?VEdGT3NFK3pLeXg5dTFWVnNPUW1pZDA5aXB3L29UK3cyZXNKSng2dXEzZS9P?=
 =?utf-8?B?S094VFZORmRhSGNUaWJhdXdhUFZXdk84WHR6SFdxeTNUVVJLMXROOG5VWW83?=
 =?utf-8?B?NWZDdFJqTXFBenNLTHdXWUVMRWNhY25BRVZpUDhMTWRjRHhuSHRWOVlUeDY4?=
 =?utf-8?B?eEZFMSswUVh2YXhqZG9XekNZL1dYWVllRlFMYVJxVlB3c0RvcEw3NmwvN1ph?=
 =?utf-8?B?R2lEeHh0UHBlR25xRmdrcVRkYlY3VGtRY2YybTF6TEFNbHgzVVRWclJQOU96?=
 =?utf-8?B?R3ZZcjA0dXVZYjIwUUxUNVlITGNrQXp4NnpjRE9vUnhMOGFEOThqU3JWb0Vu?=
 =?utf-8?B?WjB3Y0lGaEtpNEpLM01EbG1KNzFzODh0S3hyQ2YweGNlNEx0SGJpQ3A3enZL?=
 =?utf-8?B?RFh2NWhUVVNOQkNlT2EyOWE5QWVHVCtDTUxhaW1OVkF2UndpampkQWtZQTdX?=
 =?utf-8?B?WmFlazNBalVDdENpOVFTd1FTdVdIcXBHZGNDSElnMnk3Ry8wQVA5T2taMnRH?=
 =?utf-8?B?dG9sNW5VTmxBRUMzQVVxemxxSGFJOGdieDY0TEI3OXZmSEQxcDdZOXFKSDAz?=
 =?utf-8?B?c2FoK2dVZXRUQmVZQlBReitEdTRXd2Y2Ukk1aHB2TDF6Skp5a0ZXblIyVUhz?=
 =?utf-8?B?TGV5cmIyQUdpc2tiY2VLejhpK2NnMjA0Sjkza2ZFU3E4NmpJQ0ExUWptM0FJ?=
 =?utf-8?B?OGFTc0R1NWlRNVM0SzMweDZUajA5LzlMUmxwamttcFgwNmEzelVId3d0d2Mr?=
 =?utf-8?B?MjRxZHFCRU9TNXV4eXZaN3dUZ1pNSkNPZ1IvalozUEF5VTlnckUrWU4xK2Zq?=
 =?utf-8?B?UlFsZCszd1FJMmFicjNsdlVsdnZVNWhiNFJOL24yUGlnSno1RGJqUXFlZlpu?=
 =?utf-8?B?bHU0MllZUVFCMC9kdGwxdFdGMDFKMnpzNjZUOGdCaksyM0ZmcmNlUFd1R1lm?=
 =?utf-8?B?WjdaQnZYMmVXQU52S1NhcjBrSTZrbEYxMUFCQ2E4bjFJVjAvY0Y3cFdDR0g0?=
 =?utf-8?B?Y3lJaXRuaTczRm4zYVJ0MlErdkNCMjRYYVdHNUtvQUZPaGw2Y0hWWUoxQ01K?=
 =?utf-8?B?RGJ0emJYNE9aRXBOTFVTMTlvaHFqL29BbFFkbTVZK1F3TnU2TEFGdEJlRUU3?=
 =?utf-8?B?d3p5ak1TNkR1Y3ZaczZtb1RnT09LMzZPQ1lNQStselNjTmg4TUdYczh4amVE?=
 =?utf-8?B?UTZwZDRKQmhiUHRsQTdTT1JwVmRxRFJ6R3VIYkhnRnZ3bkJZWmRWWG8rbFFR?=
 =?utf-8?B?Qm9Oa0NKVkFrVmlKZU94a1hjOE5vVndDaXRuU2FmOXFva1dZNCtaWnJ0ZU1h?=
 =?utf-8?B?MEFzUi9YMDlSU1p3WHVaUnZndjRGdHJuL3F2UnFvM3BTSjRXeVlHYnMxNmlR?=
 =?utf-8?B?LytDNXpqRWI4VUNFRExRMXZHVktzc3phcFRFb0VWdnVva1drS2FXYk96Y1BM?=
 =?utf-8?B?YXBTK2JXS01aTStqdWV1YStQTy9OcjJNQ20zeGI0RjJEVytkM3F4WXJGQ0oz?=
 =?utf-8?B?clFIV3ZST1JPQ2VOVjJxQ281YnRBTWJSVS9GcitYRkxzNnI5YjVNTG1ReU1m?=
 =?utf-8?B?WWJpNW5NNVZXTVBCcFdYc2lZSFR4NFVoeFJtU3pwcWFxaFRidHUrMzlmUXlQ?=
 =?utf-8?B?dzB3R1J4Y3pWWWxDaVhhdUJyd1hSY1krWkMxWHBMTkhyTjZpU1cwMDV1TC9u?=
 =?utf-8?B?dmVhMjFCT3lyU1lDSkEwNk5Na09qU0tyY0NQUURHb2lnS2hOWk1hakxFbmxF?=
 =?utf-8?B?REJvSFRtSllFMEhSUWtYc0hvZS9TTnlMb2haQk9DaU5GaXl3WDBhM3BjTEZo?=
 =?utf-8?B?dzBLdEdJRW9Ubm5uTTZVY1F1aXJNTVBjTVNVQU53M0xZb0svVEtJZlVLcGVq?=
 =?utf-8?B?NVJ1eDVwZ0lTTHpES0JiQlhCbU8zQ1BTUVU2UDA4Y243UUhTSFI3NHlGeVF2?=
 =?utf-8?B?dzg1NnJ5enZOQmdmZG9zYkZhUi9rUXdmSHJydndrTHNIY2RJeE45amNuK0ZO?=
 =?utf-8?Q?E4Pzb9POQj0GTvKApQ?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e98850c1-269e-4ade-b0bb-08df58bc34df
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 01:55:47.2402 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: AxBB15IL+nF6KlkZk+eXQYs9tzgoFqa0aiLu1M/W5JJLhlGHer3fGR3J4MimkXuV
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

YW1kZ3B1X2FtZGtmZF9ncHV2bV9hbGxvY19tZW1vcnlfb2ZfZ3B1KCkgYnVpbGRzIHRoZSBTRyB0
YWJsZSBvZiBhCkRPT1JCRUxMIG9yIE1NSU9fUkVNQVAgQk8gZnJvbSB0aGUgZnVsbCByZXF1ZXN0
ZWQgc2l6ZSwgdGhlbiBoYWx2ZXMgdGhlCnNpemUgZm9yIEFRTF9RVUVVRV9NRU0gYmVmb3JlIGl0
IGNyZWF0ZXMgdGhlIEJPLiBXaXRoIERPT1JCRUxMIHwKQVFMX1FVRVVFX01FTSBhbmQgdGhlIHR3
by1wYWdlIGRvb3JiZWxsIHNsaWNlLCB0aGUgQk8gaGFzIG9uZSBwYWdlIGFuZAppdHMgU0cgdGFi
bGUgdHdvLiBQaW5uaW5nIGl0IGF0IGFsbG9jIG1ha2VzCmRybV9wcmltZV9zZ190b19kbWFfYWRk
cl9hcnJheSgpIGZpbmQgbW9yZSBTRyBwYWdlcyB0aGFuIHRoZSBCTydzIERNQQphZGRyZXNzIGFy
cmF5IGhvbGRzOiBpdCBmaWxscyB0aGUgYXJyYXksIHdhcm5zIGFuZCByZXR1cm5zIGFuIGVycm9y
CnRoYXQgdGhlIGJpbmQgaWdub3Jlcy4gVGhlIGlvY3RsIHN0aWxsIHJldHVybnMgMCwgd2l0aCBh
IEJPIHRoYXQgY292ZXJzCm9ubHkgaGFsZiBvZiB0aGUgcHJvY2VzcyBkb29yYmVsbHMuIEFueSBw
cm9jZXNzIHRoYXQgY2FuIG9wZW4gL2Rldi9rZmQKYW5kIGEgcmVuZGVyIG5vZGUgY2FuIGRvIHRo
aXMsIGFuZCB3aXRoIHBhbmljX29uX3dhcm49MSBpdCB0YWtlcyB0aGUKbWFjaGluZSBkb3duLiBB
IHJlcHJvZHVjZXIgdGhhdCBhbGxvY2F0ZXMgRE9PUkJFTEwgfCBBUUxfUVVFVUVfTUVNCndpdGgg
dGhlIGRvb3JiZWxsIHNsaWNlIHNpemUgZ2l2ZXM6CgogIFdBUk5JTkc6IGRyaXZlcnMvZ3B1L2Ry
bS9kcm1fcHJpbWUuYzoxMDg5IGF0IGRybV9wcmltZV9zZ190b19kbWFfYWRkcl9hcnJheSsweDg0
LzB4YzAKICBSSVA6IDAwMTA6ZHJtX3ByaW1lX3NnX3RvX2RtYV9hZGRyX2FycmF5KzB4ODQvMHhj
MAogIENhbGwgVHJhY2U6CiAgIGFtZGdwdV9ib19tb3ZlKzB4MjEzLzB4ODQwIFthbWRncHVdCiAg
IHR0bV9ib19oYW5kbGVfbW92ZV9tZW0rMHhiNi8weDE2MAogICB0dG1fYm9fdmFsaWRhdGUrMHhk
ZS8weDE5MAogICBhbWRncHVfYm9fcGluKzB4MTNjLzB4MjUwIFthbWRncHVdCiAgIGFtZGdwdV9h
bWRrZmRfZ3B1dm1fcGluX2JvKzB4NzgvMHgxYzAgW2FtZGdwdV0KICAgYW1kZ3B1X2FtZGtmZF9n
cHV2bV9hbGxvY19tZW1vcnlfb2ZfZ3B1KzB4NjllLzB4YTMwIFthbWRncHVdCiAgIGtmZF9pb2N0
bF9hbGxvY19tZW1vcnlfb2ZfZ3B1KzB4MzE0LzB4NTMwIFthbWRncHVdCgpBUUwgcXVldWUgbWVt
b3J5IGlzIG9yZGluYXJ5IG1lbW9yeSBtYXBwZWQgdHdpY2UsIHdoaWNoIGRvZXMgbm90IGFwcGx5
CnRvIGRvb3JiZWxscyBvciBNTUlPLCBhbmQgdXNlciBzcGFjZSBuZXZlciBzZXRzIEFRTF9RVUVV
RV9NRU0gb24gdGhlc2UKQk9zLiBSZWplY3QgdGhlIGNvbWJpbmF0aW9uIHdpdGggLUVJTlZBTCwg
bmV4dCB0byB0aGUgZXhpc3Rpbmcgc2l6ZQpjaGVjayBmb3IgdGhlIFNHIHRhYmxlLgoKRml4ZXM6
IGI0MDhhNTQ4ODQ2ZiAoImRybS9hbWRrZmQ6IEFkZCBzdXBwb3J0IGZvciBkb29yYmVsbCBCT3Mi
KQpDby1kZXZlbG9wZWQtYnk6IFNhaSBBbmtpdGggQXZlcmluZW5pIDxTYWlBbmtpdGguQXZlcmlu
ZW5pQGFtZC5jb20+ClNpZ25lZC1vZmYtYnk6IFNhaSBBbmtpdGggQXZlcmluZW5pIDxTYWlBbmtp
dGguQXZlcmluZW5pQGFtZC5jb20+ClNpZ25lZC1vZmYtYnk6IFByYW5lZXRoIFZhbGxlbSA8cHJh
bmVldGgudmFsbGVtQGFtZC5jb20+Ci0tLQogZHJpdmVycy9ncHUvZHJtL2FtZC9hbWRncHUvYW1k
Z3B1X2FtZGtmZF9ncHV2bS5jIHwgNiArKysrKy0KIDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlv
bnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vYW1kL2Ft
ZGdwdS9hbWRncHVfYW1ka2ZkX2dwdXZtLmMgYi9kcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9h
bWRncHVfYW1ka2ZkX2dwdXZtLmMKaW5kZXggYTY2MTY0NDdhYmM4Li4xNDNmMzBhNGMzOGQgMTAw
NjQ0Ci0tLSBhL2RyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1L2FtZGdwdV9hbWRrZmRfZ3B1dm0u
YworKysgYi9kcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9hbWRncHVfYW1ka2ZkX2dwdXZtLmMK
QEAgLTE3OTAsNyArMTc5MCwxMSBAQCBpbnQgYW1kZ3B1X2FtZGtmZF9ncHV2bV9hbGxvY19tZW1v
cnlfb2ZfZ3B1KAogCQl9IGVsc2UgaWYgKGZsYWdzICYgKEtGRF9JT0NfQUxMT0NfTUVNX0ZMQUdT
X0RPT1JCRUxMIHwKIAkJCQkgICAgS0ZEX0lPQ19BTExPQ19NRU1fRkxBR1NfTU1JT19SRU1BUCkp
IHsKIAkJCWJvX3R5cGUgPSB0dG1fYm9fdHlwZV9zZzsKLQkJCWlmIChzaXplID4gVUlOVF9NQVgp
CisJCQkvKiBUaGUgU0cgdGFibGUgY292ZXJzIHRoZSBmdWxsIHNpemUsIHNvIHRoZSBBUUwKKwkJ
CSAqIGhhbHZpbmcgYmVsb3cgd291bGQgbWFrZSBpdCBsYXJnZXIgdGhhbiB0aGUgQk8uCisJCQkg
Ki8KKwkJCWlmIChzaXplID4gVUlOVF9NQVggfHwKKwkJCSAgICAoZmxhZ3MgJiBLRkRfSU9DX0FM
TE9DX01FTV9GTEFHU19BUUxfUVVFVUVfTUVNKSkKIAkJCQlyZXR1cm4gLUVJTlZBTDsKIAkJCXNn
ID0gY3JlYXRlX3NnX3RhYmxlKCpvZmZzZXQsIHNpemUpOwogCQkJaWYgKCFzZykKLS0gCjIuNDMu
MAoK
