Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6AC8606A32D
	for <amd-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 14:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QmL+ik5V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 467F311295F;
	Thu,  3 Dec 2026 14:41:18 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010040.outbound.protection.outlook.com [52.101.46.40])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 528A711295D
 for <amd-gfx@lists.freedesktop.org>; Thu,  3 Dec 2026 14:41:12 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WBxYXwiOU4oNSZRtcHdmkqND7S8XlEIwi7aPEXEyNFiRZroe7mOlRaWQxgHa3ouL7/D3S/WREPi0Y4qXbUMqNsS7CsjLm9tuPr5BPihOaaKFQGRQaOnH9+Q60geybzSeKh5I0BJHjRqsnFSJgHvrs+5FdETs66hBDJXyo3DYkNCdk/7txmQ2XPq6KeWnGR3Nt9quantkIkCdLtHRCwhwIS8kd+jDIs/0tdZQD8Z+bGRHKYYS+Oyouo+gobvsCI5k+Db+4EB4hDRHoNgt0MBeeyMJvCZTO2j/Pzbk4ifaoHJvS/WAOfUp3L447ncgFoD/Iqze4WBjgxkGJogvkEgZGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EGD2fpkglwRJ4J8cQG25c+lPKWMYqd5STLSdPNeOMUk=;
 b=qw1WcpNVczya5yXGC6j8MKinkwLtGoaD7dP/s2Es0HlWS7ObGeP+ZhRGJaE7sDSmcdposN8ra7BYSrJnz+TabP4b+aJ1KFxRv1FB0a5X8UIRy8giuqevf0+wlhiMbiE1MIleYT7SrZNirnWrgVRqf1iGfcW5VKrS7tpyeGWC4PRE2MtLSWteFU8YXEducjq6vXpfzRSu+25dxS+iYGfK28TNpOjcYe04FE9sKV6TtssHCW8nAtCU6Dch1+Rod7HeL/VxSwsKKRzXoWY/y8+DabPk4oH8gNRnBhMAOzL3Y+s0QTy6ju6x4Okcm/UsjMMA6jVsFi/oHIJWdIoo4owQ0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EGD2fpkglwRJ4J8cQG25c+lPKWMYqd5STLSdPNeOMUk=;
 b=QmL+ik5VZQVtUWzv3qinIzgtH66j4JDev4Gj81Hq8SXY+rI7V+U0BcOQDdQRn951tghdS8w7UOL63RGoQLtE9s+3uaMt9qDfdTxWtsA83TiV1eTU+N4ZMumbVa/V0p4xsSmK0EY1exsossb59OwSuyg+BvVzmOe5nfdokytWO/0=
Received: from CH8PR12MB918461.namprd12.prod.outlook.com
 (2603:10b6:610:704::16) by PH0PR12MB7888.namprd12.prod.outlook.com
 (2603:10b6:510:28b::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 14:41:03 +0000
Received: from CH8PR12MB918461.namprd12.prod.outlook.com
 ([fe80::3753:be46:9d1f:3fa2]) by CH8PR12MB918461.namprd12.prod.outlook.com
 ([fe80::3753:be46:9d1f:3fa2%7]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 14:41:03 +0000
From: "Kasiviswanathan, Harish" <Harish.Kasiviswanathan@amd.com>
To: "Huang, JinHuiEric" <JinHuiEric.Huang@amd.com>,
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Subject: Re: [PATCH v2] drm/amdkfd: load-balance SDMA_BY_ENG_ID queue
 allocation across engines
Thread-Topic: [PATCH v2] drm/amdkfd: load-balance SDMA_BY_ENG_ID queue
 allocation across engines
Thread-Index: AQHdgouxQQZtlVrHcUSEtxb0FktTgLdLYn8T
Date: Thu, 3 Dec 2026 14:41:03 +0000
Message-ID: <CH8PR12MB918461F85D236C5EBA4C418A098C4B2@CH8PR12MB918461.namprd12.prod.outlook.com>
References: <20261102154823.20736-1-jinhuieric.huang@amd.com>
 <20261202183309.49983-1-jinhuieric.huang@amd.com>
In-Reply-To: <20261202183309.49983-1-jinhuieric.huang@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-03T14:41:02.869Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD
 General; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=1;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH8PR12MB918461:EE_|PH0PR12MB7888:EE_
x-ms-office365-filtering-correlation-id: f19cf6ca-58e7-40bd-a17c-08df514b74d3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|4143699003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|38070700021;
x-microsoft-antispam-message-info: SO9pvux05CDH4tS8yRP6spEhHAKqJGGDU8ZEr4ARfyFF66JtgqRBHPxCBrawLCy+uhHhQpmwvtvToVcLtswcWygfXGTMeYyZPKPqSe24ZbCeK5Wcyc3M65ErSgG/eZUWx9IBsd5NmzOduhHoepmHs0mB6am7ZgzCQw7ac2/7CkEZFxXgHLz5Kr7FJpan3lVCEB6MogQ1RYf9COmdzgSuxiNWQi5UxZlLIGpLKNiToZ0TyDzCIKM6DsAQ54PL+eeiPd6Eg3ION5bWcmoy4DPcQGtFDtF33c1Lzf4M51wvHEjqxe/jRxpKLt83CjfGwBG1PAdTrVBqbDpRsIwj52rCngKM4FZpA6Uz0jjYclZMGvfAVJlcEy9GLMb5Gne9oBpqlHeEUz87tiH36hAA2AYddgsSGG5er2RiOhWGa4o8SqPDlRVejUQF6RbMC64i9G9sJyZjgS3gZMNW3q4UOZu9pElXPOqqUJGYUZLLSWdyQtkQ6QHz9+Sye1t5WzAcPXeLJMXRPdHXVozhRuvqXtKgWk0+1xlKFpFfSsTUo5PB5bjd8z1z4SW25AiZr4wX0Dd2auYOA702OBJ1boYx5J6kto9wH0WhNQ9weuFZ9gJxGvj6Wj25UTpqM2N+PGE4Ikm59yOts94SnL52fCvd1h3+cE2ObWBv6QFEWL6cqMcTPLwpTBfTS6CNt011IhjlzX2rAr+fWmpWGcvyg6450DWLg7AfiRNhenbAM6B7+GTtMAU=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH8PR12MB918461.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?R7cOTzecEZIXMdf/JA9Npib/BsY+PbALbsMdL6p5dJdo8Jb5XcxFkuDEjI?=
 =?iso-8859-1?Q?Ido7zgoYIdPHr/PFeYZ/RMWGZRHCySHp4/f+3OZPPmDjzwDBvszDrp8ynt?=
 =?iso-8859-1?Q?nBj+agt578v/8FLRfhYX7UBZePik6HL6l6MhKlfHVIYS5qgLAtFu6CyyN6?=
 =?iso-8859-1?Q?v0a66txFaqyINnloJoxvHxC2oRzTsGga28BDTNLKm54RBydzjgsc5ND9+5?=
 =?iso-8859-1?Q?FSr8McLngkDu2CoR2uBIypE4A1iIEC/skmWltpKE0YZbqZ8Q10yyaqdI2h?=
 =?iso-8859-1?Q?6G/h+W3KWfKfLfnAUgVfp4HPLfWRLL6jWGbiJkMI9vEgdgGDIsFlvuoONP?=
 =?iso-8859-1?Q?R5SnjTCXSGRJ2WMvKk83BboGTeIgGYvoJBwuvqtlijQAtVMGnMEJwO7Pn1?=
 =?iso-8859-1?Q?dbFQjvnCYKdbdW2CeRkiqAwTpp1tRNrLFDmYzTTCev1/wuESvj0ZrRvtpj?=
 =?iso-8859-1?Q?G8iMw9OKn/q0sDaC5uS35ByG/xR8JQIhPPjYOWk334tWjOWqdSMn490rhA?=
 =?iso-8859-1?Q?9jxczp1vmt/0FzI+2b6RbA1R1PgjjyrtoAj1Z862Ftk8W1Rsuo+WIZe6aE?=
 =?iso-8859-1?Q?/v6scZwQ4Rnpua+XZT/xJKBzNNlewOijaNNbszOsNxcTnsP1Vd+V8xaN9v?=
 =?iso-8859-1?Q?qw3JVTkLZQ9u4cicsnSa68UGzOzIJfWFycGy4EIptJMMfgNdroqW/DNiFL?=
 =?iso-8859-1?Q?6Pl/7z0ssXI7JpaQeSv6H6eHNO6w4onpPTVJib/Op0IU4Rn0oC7y/ugQkV?=
 =?iso-8859-1?Q?fMPWL2TUyhpqmn30vFku8tSVTvaiS1JCbhnafjfpDcdtnokTPst3tZQ4lx?=
 =?iso-8859-1?Q?Z1RfpNZbU0y9klSLGXYpVml0GiDvvfp3Gg2zkp8UbNUhjNAXJlSGqdtJv/?=
 =?iso-8859-1?Q?kfMBuUgIP8eGFvRZYJ9STtlSQBji8srKYi/28ICiKQ9UJ+9mnAmVzL5pmN?=
 =?iso-8859-1?Q?WfZckD4OcB5eb502NzkT5g7qbBjzSKJnZ9HTt4zYG1zceSYc3LuHrTxzE0?=
 =?iso-8859-1?Q?Q+6fkNKqmFADE5wq4dJAb6viF//ropcNd7k8GxW2b+TX89LWvnLeZSf6Z+?=
 =?iso-8859-1?Q?S6X0HcxoQ6KlnzP7ZkOtDxlzaoVhVOvW1v7UQ/Bib95Svmt3OvQ32Gvlpv?=
 =?iso-8859-1?Q?sGK3JJnqp5UsABet36dLuN4qDvVc50l/M6+TjSC35LNUdHMgK3989PGU9x?=
 =?iso-8859-1?Q?Gw8hBMoEqmis320gJPISA6ey8ANWH2atylYg2tlyrNQZ1LnvhgtENVhdog?=
 =?iso-8859-1?Q?YlBc6yCOd+xg1lVEGY0IBc8mfS+nMP5OiMDnnbRt9mLOFNwLbyy0MsC2T5?=
 =?iso-8859-1?Q?QwTORL4UN3d6Js/mSxT7wQEKFOeXoW/Eq6tO3iulDiokgugeTRd2EwEDTX?=
 =?iso-8859-1?Q?CNz3gtl9EupMFHnGjzpxOhAAmBlmHjCFK46rCi+bXIwi1en5gG8BYdekG6?=
 =?iso-8859-1?Q?iOyTzSB75Z25Z1yrMG3tJzqsH9rYNUgU7TSMXo9rJ4vbu0Zuir9c2IhqWj?=
 =?iso-8859-1?Q?PohNe2k+xG41Pn8xbs/3KHkICnJRJ2cP4Yb+5SSQuP4dQ/uANlPCtTDT90?=
 =?iso-8859-1?Q?Bs//ndP+aKUdfGs8yjx3Kze7l+b2uEiH4Ev+KDWkJJWQIGscCasp0ZnOP0?=
 =?iso-8859-1?Q?AtrCnN0KoGQGcX/W0q9jHLi5BxjIcuNb8Fj9wpn8Qt4PiKIaqC0VgUPAsi?=
 =?iso-8859-1?Q?cjpHfiZLY5J42kEVnJL4FgSMpKsPBf4p/9Vx7BBLpFmp8V/a0p9b1k793q?=
 =?iso-8859-1?Q?+xQpWijCZtbK8rDKAjXQcowmCyYMeUwAyoWopE+Ni/FqHp?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH8PR12MB918461.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f19cf6ca-58e7-40bd-a17c-08df514b74d3
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 14:41:03.3162 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: IDsr08S1FMeZhMc+XFNPIka4JBB2siVamXFSwxnu+WuMox2DdJS/bTRP/+xkYcHgGtQqCYgZ7zy9XXHTWuq+Ew==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB7888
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

Minor nit-picks, with that fixed, this patch is Reviewed-by: Harish Kasivis=
wanathan <Harish.Kasiviswanathan@amd.com>=0A=
=0A=
(a) Typo: + * cross-process-shared state with redirecting preferred **oder*=
*: requested =0A=
=0A=
(b) pr_debug("SDMA engine %u busy, redirecting queue to idle engine %u\n",=
=0A=
+                                requested_engine + eng_offset, start_engin=
e + eng_offset); --> this statement is not completely true as it could be r=
edirected to non-idle engine. Something like below would be better.=0A=
=0A=
pr_debug("SDMA engine %u shared or full, redirecting queue to engine %u\n",=
=0A=
	 requested_engine + eng_offset, start_engine + eng_offset);=0A=
=0A=
=0A=
Best Regards,=0A=
Harish=0A=
=0A=
=0A=
________________________________________=0A=
From: Huang, JinHuiEric <JinHuiEric.Huang@amd.com>=0A=
Sent: Wednesday, December 2, 2026 1:33 PM=0A=
To: amd-gfx@lists.freedesktop.org <amd-gfx@lists.freedesktop.org>=0A=
Cc: Kasiviswanathan, Harish <Harish.Kasiviswanathan@amd.com>; Huang, JinHui=
Eric <JinHuiEric.Huang@amd.com>=0A=
Subject: [PATCH v2] drm/amdkfd: load-balance SDMA_BY_ENG_ID queue allocatio=
n across engines=0A=
=0A=
=0A=
ROCr picks a P2P SDMA engine independently per process, so many=0A=
=0A=
processes sharing a GPU can converge on the same engine while sibling=0A=
=0A=
engines idle. Use the existing per-engine sdma_bitmap/xgmi_sdma_bitmap=0A=
=0A=
occupancy, already tracked across all processes, to redirect queue=0A=
=0A=
creation to a less contended sibling engine when the requested one is=0A=
=0A=
shared with another process or full. Prefers (in order): a fully idle=0A=
=0A=
sibling, a sibling used only by this process, the requested engine if=0A=
=0A=
it still has room, then any sibling with room.=0A=
=0A=
=0A=
=0A=
No uAPI change: KFD never reports the allocated sdma_engine_id back to=0A=
=0A=
userspace, so this redirect is fully transparent to existing callers.=0A=
=0A=
=0A=
=0A=
v2: consider reserved sdma queues per engine (Harish)=0A=
=0A=
=0A=
=0A=
Signed-off-by: Eric Huang <jinhuieric.huang@amd.com>=0A=
=0A=
---=0A=
=0A=
=A0.../drm/amd/amdkfd/kfd_device_queue_manager.c | 154 +++++++++++++++++-=
=0A=
=0A=
=A01 file changed, 147 insertions(+), 7 deletions(-)=0A=
=0A=
=0A=
=0A=
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c b/driver=
s/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c=0A=
=0A=
index 58c7da5997529..71c3918bb926a 100644=0A=
=0A=
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c=0A=
=0A=
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c=0A=
=0A=
@@ -72,7 +72,8 @@ static inline void deallocate_hqd(struct device_queue_man=
ager *dqm,=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0 struct queue *q);=0A=
=0A=
=A0static int allocate_hqd(struct device_queue_manager *dqm, struct queue *=
q);=0A=
=0A=
=A0static int allocate_sdma_queue(struct device_queue_manager *dqm,=0A=
=0A=
-=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0 struct queue *q, const uint32_t *restore_sdma_id);=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0 struct queue *q, struct qcm_process_device *qpd,=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0 const uint32_t *restore_sdma_id);=0A=
=0A=
=A0=0A=
=0A=
=A0static int reset_queues_on_hws_hang(struct device_queue_manager *dqm, bo=
ol is_sdma);=0A=
=0A=
=A0static struct queue *find_queue_by_doorbell_offset(struct device_queue_m=
anager *dqm,=0A=
=0A=
@@ -804,7 +805,7 @@ static int create_queue_nocpsch(struct device_queue_man=
ager *dqm,=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 q-=
>pipe, q->queue);=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 } else if (q->properties.type =3D=3D KFD_QUEUE_TYP=
E_SDMA ||=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 q->properties.type =3D=3D =
KFD_QUEUE_TYPE_SDMA_XGMI) {=0A=
=0A=
-=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 retval =3D allocate_sdma_queue(=
dqm, q, qd ? &qd->sdma_id : NULL);=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 retval =3D allocate_sdma_queue(=
dqm, q, qpd, qd ? &qd->sdma_id : NULL);=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (retval)=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 go=
to deallocate_vmid;=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 dqm->asic_ops.init_sdma_vm=
(dqm, q, qpd);=0A=
=0A=
@@ -1954,8 +1955,131 @@ static int stop_nocpsch(struct device_queue_manager=
 *dqm)=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 return 0;=0A=
=0A=
=A0}=0A=
=0A=
=A0=0A=
=0A=
+/*=0A=
=0A=
+ * Count how many of one physical SDMA engine's queue slots are already=0A=
=0A=
+ * claimed by a queue, by any process sharing this device. Per-engine slot=
s=0A=
=0A=
+ * are interleaved in the bitmap with a stride of num_engines, i.e. engine=
=0A=
=0A=
+ * "engine" owns bits {engine, engine + num_engines, engine + 2*num_engine=
s, ...}.=0A=
=0A=
+ */=0A=
=0A=
+static uint32_t sdma_engine_busy_slots(unsigned long *bitmap, uint32_t num=
_engines,=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 uint32_t num_queues, uint32_t en=
gine)=0A=
=0A=
+{=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 uint32_t slot, busy =3D 0;=0A=
=0A=
+=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 for (slot =3D engine; slot < num_queues; slot +=3D num_=
engines)=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (!test_bit(slot, bitmap))=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 busy++;=
=0A=
=0A=
+=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 return busy;=0A=
=0A=
+}=0A=
=0A=
+=0A=
=0A=
+/*=0A=
=0A=
+ * Count how many of this engine's busy slots (per sdma_engine_busy_slots(=
))=0A=
=0A=
+ * are already owned by the calling process itself, by walking its own=0A=
=0A=
+ * (typically short) queue list rather than every queue on the device.=0A=
=0A=
+ */=0A=
=0A=
+static uint32_t sdma_engine_own_slots(struct qcm_process_device *qpd, uint=
32_t num_engines,=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 bool is_xgmi, uint32_t engine)=0A=
=0A=
+{=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 struct queue *cur;=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 uint32_t count =3D 0;=0A=
=0A=
+=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 list_for_each_entry(cur, &qpd->queues_list, list) {=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 bool cur_is_xgmi =3D cur->prope=
rties.type =3D=3D KFD_QUEUE_TYPE_SDMA_XGMI;=0A=
=0A=
+=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (cur->properties.type !=3D K=
FD_QUEUE_TYPE_SDMA &&=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 cur->properties.typ=
e !=3D KFD_QUEUE_TYPE_SDMA_XGMI)=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 continu=
e;=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (cur_is_xgmi !=3D is_xgmi)=
=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 continu=
e;=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if ((cur->sdma_id % num_engines=
) =3D=3D engine)=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 count++=
;=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 }=0A=
=0A=
+=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 return count;=0A=
=0A=
+}=0A=
=0A=
+=0A=
=0A=
+/*=0A=
=0A=
+ * KFD_QUEUE_TYPE_SDMA_BY_ENG_ID callers (ROCr in particular) always ask f=
or=0A=
=0A=
+ * one concrete engine id, picked with no visibility into what other=0A=
=0A=
+ * processes sharing this GPU have already claimed. When several independe=
nt=0A=
=0A=
+ * processes make the same locally-reasonable choice -- e.g. each one's=0A=
=0A=
+ * round-robin or recommended-engine logic lands on "the first XGMI peer I=
=0A=
=0A=
+ * ever talked to" -- they collide on one physical SDMA engine while sibli=
ng=0A=
=0A=
+ * engines sit completely idle, splitting that one engine's bandwidth acro=
ss=0A=
=0A=
+ * every colliding process instead of spreading the traffic out.=0A=
=0A=
+ *=0A=
=0A=
+ * dqm->sdma_bitmap / xgmi_sdma_bitmap already record per-engine slot=0A=
=0A=
+ * occupancy across every process on this device. Reuse that existing,=0A=
=0A=
+ * cross-process-shared state with redirecting preferred oder: requested=
=0A=
=0A=
+ * engine not foreign-shared and still has room, a fully idle sibling,=0A=
=0A=
+ * a sibling used only by this process, the requested engine if it still=
=0A=
=0A=
+ * has room, then any sibling with room.=0A=
=0A=
+ */=0A=
=0A=
+static uint32_t pick_sdma_engine(struct qcm_process_device *qpd, unsigned =
long *bitmap,=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0 uint32_t num_engines, uint32_t num_queues, uint32_=
t reserved,=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0 bool is_xgmi, uint32_t requested_engine)=0A=
=0A=
+{=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 uint32_t eng, user_busy, own, user_slots =3D num_queues=
 / num_engines - reserved;=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 bool requested_has_room;=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 int fallback_own_eng =3D -1, fallback_any_eng =3D -1;=
=0A=
=0A=
+=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 /*=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0 * Reserved slots are permanently cleared in the bitm=
ap but belong to=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0 * no process, so exclude them before the idle and ow=
ner checks.=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0 */=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 user_busy =3D sdma_engine_busy_slots(bitmap, num_engine=
s, num_queues,=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 requested_engine) - res=
erved;=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 if (user_busy =3D=3D 0)=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 return requested_engine;=0A=
=0A=
+=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 requested_has_room =3D user_busy < user_slots;=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 own =3D sdma_engine_own_slots(qpd, num_engines, is_xgmi=
, requested_engine);=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 if (own =3D=3D user_busy && requested_has_room)=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 return requested_engine;=0A=
=0A=
+=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 /*=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0 * Single pass over sibling engines: return an idle o=
ne immediately.=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0 * Otherwise remember the first sibling with room, sp=
lit into a=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0 * same-process-only candidate and a general one, so =
a fallback that=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0 * is merely shared with ourselves outranks one share=
d with another=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0 * process.=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0 */=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 for (eng =3D 0; eng < num_engines; eng++) {=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 uint32_t eng_busy, eng_own;=0A=
=0A=
+=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (eng =3D=3D requested_engine=
)=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 continu=
e;=0A=
=0A=
+=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 eng_busy =3D sdma_engine_busy_s=
lots(bitmap, num_engines, num_queues, eng) -=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0 reserved;=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (eng_busy =3D=3D 0)=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 return =
eng;=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (eng_busy >=3D user_slots)=
=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 continu=
e;=0A=
=0A=
+=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (fallback_any_eng < 0)=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 fallbac=
k_any_eng =3D eng;=0A=
=0A=
+=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (fallback_own_eng < 0) {=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 eng_own=
 =3D sdma_engine_own_slots(qpd, num_engines, is_xgmi, eng);=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (eng=
_own =3D=3D eng_busy)=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0 fallback_own_eng =3D eng;=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 }=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 }=0A=
=0A=
+=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 if (fallback_own_eng >=3D 0)=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 return (uint32_t)fallback_own_e=
ng;=0A=
=0A=
+=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 if (requested_has_room)=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 return requested_engine;=0A=
=0A=
+=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 return fallback_any_eng >=3D 0 ? (uint32_t)fallback_any=
_eng : requested_engine;=0A=
=0A=
+}=0A=
=0A=
+=0A=
=0A=
=A0static int allocate_sdma_queue(struct device_queue_manager *dqm,=0A=
=0A=
-=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0 struct queue *q, const uint32_t *restore_sdma_id)=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0 struct queue *q, struct qcm_process_device *qpd,=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0 const uint32_t *restore_sdma_id)=0A=
=0A=
=A0{=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 struct device *dev =3D dqm->dev->adev->dev;=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 int bit;=0A=
=0A=
@@ -2026,7 +2150,9 @@ static int allocate_sdma_queue(struct device_queue_ma=
nager *dqm,=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 kf=
d_get_num_xgmi_sdma_engines(dqm->dev);=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 } else if (q->properties.type =3D=3D KFD_QUEUE_TYP=
E_SDMA_BY_ENG_ID) {=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 int i, num_queues, num_eng=
ines, eng_offset =3D 0, start_engine;=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 uint32_t requested_engine;=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 bool free_bit_found =3D fa=
lse, is_xgmi =3D false;=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 unsigned long *engine_bitmap;=
=0A=
=0A=
=A0=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (q->properties.sdma_eng=
ine_id < kfd_get_num_sdma_engines(dqm->dev)) {=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 nu=
m_queues =3D get_num_sdma_queues(dqm);=0A=
=0A=
@@ -2039,16 +2165,30 @@ static int allocate_sdma_queue(struct device_queue_=
manager *dqm,=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 q-=
>properties.type =3D KFD_QUEUE_TYPE_SDMA_XGMI;=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 is=
_xgmi =3D true;=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 }=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 engine_bitmap =3D is_xgmi ? dqm=
->xgmi_sdma_bitmap : dqm->sdma_bitmap;=0A=
=0A=
+=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 /*=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 * Treat the caller's engine =
id as a preference, not a mandate:=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 * redirect onto an idle sibl=
ing engine if the requested one is=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 * already shared by another =
queue. See pick_sdma_engine().=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 */=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 requested_engine =3D q->propert=
ies.sdma_engine_id - eng_offset;=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 start_engine =3D pick_sdma_engi=
ne(qpd, engine_bitmap, num_engines, num_queues,=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 dqm->dev=
->kfd->device_info.num_reserved_sdma_queues_per_engine,=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 is_xgmi,=
 requested_engine);=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (start_engine !=3D requested=
_engine)=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 pr_debu=
g("SDMA engine %u busy, redirecting queue to idle engine %u\n",=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0 requested_engine + eng_offset, start_engine + eng_off=
set);=0A=
=0A=
=A0=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 /* Scan available bit base=
d on target engine ID. */=0A=
=0A=
-=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 start_engine =3D q->properties.=
sdma_engine_id - eng_offset;=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 for (i =3D start_engine; i=
 < num_queues; i +=3D num_engines) {=0A=
=0A=
=A0=0A=
=0A=
-=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (!te=
st_bit(i, is_xgmi ? dqm->xgmi_sdma_bitmap : dqm->sdma_bitmap))=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (!te=
st_bit(i, engine_bitmap))=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0 continue;=0A=
=0A=
=A0=0A=
=0A=
-=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 clear_b=
it(i, is_xgmi ? dqm->xgmi_sdma_bitmap : dqm->sdma_bitmap);=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 clear_b=
it(i, engine_bitmap);=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 q-=
>sdma_id =3D i;=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 q->prop=
erties.sdma_engine_id =3D start_engine + eng_offset;=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 q-=
>properties.sdma_queue_id =3D q->sdma_id / num_engines;=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 fr=
ee_bit_found =3D true;=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 br=
eak;=0A=
=0A=
@@ -2423,7 +2563,7 @@ static int create_queue_cpsch(struct device_queue_man=
ager *dqm, struct queue *q,=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 q->properties.type =3D=3D =
KFD_QUEUE_TYPE_SDMA_XGMI ||=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 q->properties.type =3D=3D =
KFD_QUEUE_TYPE_SDMA_BY_ENG_ID) {=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 dqm_lock(dqm);=0A=
=0A=
-=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 retval =3D allocate_sdma_queue(=
dqm, q, qd ? &qd->sdma_id : NULL);=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 retval =3D allocate_sdma_queue(=
dqm, q, qpd, qd ? &qd->sdma_id : NULL);=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 dqm_unlock(dqm);=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (retval)=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 go=
to out;=0A=
=0A=
--=0A=
=0A=
2.43.0=0A=
=0A=
=0A=
=0A=
