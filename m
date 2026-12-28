Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A08D7606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 06:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ByKrsDW3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3131510ED10;
	Mon, 28 Dec 2026 06:50:01 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011060.outbound.protection.outlook.com
 [40.93.194.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9A06310ED10
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 06:49:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M6o5/zqAPQUOVzKSmUm9g6WmNUqI+suTuOEJA8OZzHxorKY6ZkiTsv07mxuNK4Mx+Mto+CJDxLahM6M/mrYganXlsQPTsjhie2O2G4Jx6tDoK42YVAZKSDit3ZKv5CFw3m4xUXYPVWTYQdxFjUMYAHxs1PB1JGqk/QAbd7VHBlC1nvSZhDm25aNmZXynwzcJr/WtuYztSztCMszAno21k439ACsJvL7hd1Dx2tJ7Fm/xS32SKzblLCM27qxX2AgHCzqw+VO3TQr5aLkb4n3DLGBKr0DHwVZ4Y/7U0YGUo/vPtjIc4taZK4h4v9fRHS6ieAbRnGw5LETxhpm7LViBTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U7yr1XUg749vRFrEkPeSxkbBIRJRNeC9Z4f8ZtJVqSg=;
 b=mLx9p5gyo+9XHI+GtfWE8WasONpPTCPEDpKolxqYJ/w5LNpmcuJ6k8Vx6npYlih5fKcbvKom2ehCy4zTJzxENVMAJk86RfjAHBREYT1YLyD9CaT59RllUfZPL7UKw66PbPUMrNc4KBqBIWh3USNcHt0YDDqOu4qeT2o+nFjzWZqJ/pJndUwHOwgk/VasKznROf2BsIfBwKMinfFT5SzQJIggmb+p53bGgyk6P7Ay+VCgZIvrECmoMJOMQ0wxehiOTIxrnvGGX2Bt4+LglAIjtykVDgoSBD+uJbRgOUKvODaSu+fo8MhL7E5os74vkBsxGg/lAofJJZo0nKkqJVji2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U7yr1XUg749vRFrEkPeSxkbBIRJRNeC9Z4f8ZtJVqSg=;
 b=ByKrsDW3Y7lteeqrSkLjjhcRjzOdqx6Mu+Ad09Mn65htTrwacITtzD6vTdCS2exk95j9hn6jLo7pceVVjyVVFr4wlmac094oy8dxzeBqJCApl2VBeYW8mLjSfu/u5Mqdzl/qhEcot8lhxzpyL3DPAbrLpnJxqhiS7l1kW6GwUDc=
Received: from SA1SPRMB0036.namprd12.prod.outlook.com (2603:10b6:806:29d::10)
 by DS0PR12MB8295.namprd12.prod.outlook.com (2603:10b6:8:f6::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 28 Dec
 2026 06:49:51 +0000
Received: from SA1SPRMB0036.namprd12.prod.outlook.com
 ([fe80::4c3f:696d:7af1:8f29]) by SA1SPRMB0036.namprd12.prod.outlook.com
 ([fe80::4c3f:696d:7af1:8f29%3]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 06:49:49 +0000
From: "Zhang, Yifan" <Yifan1.Zhang@amd.com>
To: "Yuan, Perry" <Perry.Yuan@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Koenig, Christian" <Christian.Koenig@amd.com>,
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Subject: RE: [PATCH] drm/amdkfd: Add checkpoint callbacks for GFX12.0 MQDs
Thread-Topic: [PATCH] drm/amdkfd: Add checkpoint callbacks for GFX12.0 MQDs
Thread-Index: AQHdlEuroO1JlkVRtkKniIzrm3nV4LdyBoCw
Date: Mon, 28 Dec 2026 06:49:49 +0000
Message-ID: <SA1SPRMB00361B91BE394F65B2048563C122A@SA1SPRMB0036.namprd12.prod.outlook.com>
References: <20261225084018.125027-1-perry.yuan@amd.com>
In-Reply-To: <20261225084018.125027-1-perry.yuan@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-28T06:49:12.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1SPRMB0036:EE_|DS0PR12MB8295:EE_
x-ms-office365-filtering-correlation-id: e8344baa-977a-4ffd-6205-08df64aec48b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|376014|261223233116899003|1800799024|366016|10067099003|6133799003|261021135927099003|261026121527099003|261022113327099003|261021123027099003|261022075727099003|261022115727099003|261026135527099003|261026140227099003|261021130227099003|261022105027099003|261021133027099003|261009223027099003|261021121427099003|261026130827099003|261102123227099003|261028144727099003|18002099003|56012099006|11063799006|38070700021|22082099003;
x-microsoft-antispam-message-info: 3RBa9ZBLIjCAnqp6FGQRWYoUOTAzOURdqYZoYMw8rglVguXRq/IEasUaFsrUg3FbaiGska71tjIaoMjmf0gAGyik9bh203o2zl8Ofqi4JyfhWAOrifMg/k/C+2LznpSrdjgbFt0DEkQtk2EZ6Q+wUnXfKEMI2WtW3gaqUF+/e47eI6B6LxE8OMf8i038uinIjyIuVhSoXQj7X4AAsVruu+hOdLqLWjv9UTWdub92G/QmQKyPKkz9q4ZdhNR+z4v7NJiRvPWQd0iM2BZnqoUpDFAkRyIxM398+7J6nP06nqknUaEZcaAEGLNZPNitDgLPElAgF2MQyYXTy6WRjL0KYCN+EvPTZnscmD99sx8zKs5FKCCuQfTHm+PosikumscNcO7o+Gvdb+2sxosYfzqc0J9bW262aFqSRtC78X7VHnTUOzwv0zzwDe4WZg1g/qAlXUS0VOZBi8Swgnz2k+L816ecuqn/DWAcOZe/vvH6rl18anbUFuAEuKqJpH/G2jJUHAbMzOEXxRITtW84QdLMXlAtWyWXhISeQdfnzvr1CIJcgdWEYgyhhOuB5lMJ6AH1MZhSTwCa7dnTFqI2+dVGIKdtEBOFy0N3GgfmCW4VcfMN05iPg5AcNEbkuJns0i6NZ4av+AoJQwr4QALHPHsGMDgXkVVFJqI4emV61J46U88WtSLddZwg4xpWe4qHXpcxr5fKiqufHAMZ7uCEK/uxUSA2rNOykItt8luNhS1GMgk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1SPRMB0036.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(261223233116899003)(1800799024)(366016)(10067099003)(6133799003)(261021135927099003)(261026121527099003)(261022113327099003)(261021123027099003)(261022075727099003)(261022115727099003)(261026135527099003)(261026140227099003)(261021130227099003)(261022105027099003)(261021133027099003)(261009223027099003)(261021121427099003)(261026130827099003)(261102123227099003)(261028144727099003)(18002099003)(56012099006)(11063799006)(38070700021)(22082099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?l9EEYE71kHyuYqBMveShQ/DbYz3ZhAAlCzkdeGTOS0slWyR7en2SGrGIZ2gS?=
 =?us-ascii?Q?a8kkCN+GOryOjp/TDja00aXH0BBN0p7EtT4wrvdA3lCOBWWY+XEJh1aeMmwo?=
 =?us-ascii?Q?vKnSdFBw9SNQgCmCLnLHDgimPI+oMr2fbPVc0bvp8GgD2gOknFwf/n8KQouh?=
 =?us-ascii?Q?Mp3NLRQe3/6eQEno5/MUWTWxSrC0ETATu0LNQ2qshUo9xckzAy3IcD/d/pUD?=
 =?us-ascii?Q?BQaKCkQ5Sj9iDtoymCk+E9on3zfa4uVHS2Bqze/Z7jzkmJvSY8D4nbCKIpKg?=
 =?us-ascii?Q?1GdCE8G2UYz8XuKonfzPYf6zMZfExk3Ihwu+IRpXYpf77gUJkT6/VOhycmO2?=
 =?us-ascii?Q?Xc3WO7o0W6OPdBkMcWg++jn/yiK8Bldj4Y8n6NoI8gVtYKYJnw8/2vBlRiAi?=
 =?us-ascii?Q?OHjdnozm6hsl8C512azCUZKO9e+7Db/n6cUxAr0PQc+ItgJ0v4Z2fPqlq/kP?=
 =?us-ascii?Q?ccyDT2W91iV09W64+aV+skALGMRYIq7yKfuLB/rtVtKc8kPZKYMQT+cx9j1b?=
 =?us-ascii?Q?n9g8DNIgXA/dUavk58tR1RFj/naXn29b0R85mW1lXmtbaXGV2H142Js3FVqy?=
 =?us-ascii?Q?qGSfiV8ohtHKqe9qQIeeqv8672bVaczV1jQJ6HNYIGRfHnbJkkT1WbroQsEo?=
 =?us-ascii?Q?hcsOWaSDKQYuUFIome+x4EmzCVbj112WXF8ape/itqIidP9r1EliMvTy/Pzy?=
 =?us-ascii?Q?ZTG075ogSuEmxOcrybb579q6f7jIeCfY9+DjV+J8mzsTdqm3Pf4WYfLS98wW?=
 =?us-ascii?Q?Khd2wSldNCDPs67/RUnBW2SlXBRzJu1j9mQsfuG6x4RdVQib7ACjVx4kriee?=
 =?us-ascii?Q?XPtZ0s9qjQ2hVv34xPn9VaG5hPe87QdV/OD929GuKjDnzMqkb7rJ1guD2XVC?=
 =?us-ascii?Q?X01yh6+iobtehLzTGd8RkO7uP+JBCPXyt36ybRxHe9be0KQDwkOpDHIZtBmY?=
 =?us-ascii?Q?RRgLd2pmv00BwHIJ/j9IwJOawLX9AXpUDtQ87qA5N3wJJR9tkDvj++pX/+SA?=
 =?us-ascii?Q?4jJddDFdmXH5jIcU00vOTflEI9X0ks3GVdGLaUJFS9p/xerYHjIiNxEKAKvs?=
 =?us-ascii?Q?F9XWw5Lw7naLiLvirBjeDlEavxnRy3a0EIt5d5PLmYtzyd5f2QIJHbv64RrR?=
 =?us-ascii?Q?5HMQjBpNo3Eno+TZCmKuIXg83cGoRd1pWzDKsLUJQPqOjvjABK/TjyonDEXd?=
 =?us-ascii?Q?++iNCy35vBdszWgmy7hpLpIyk+YrpfS9izLQAE5v+krGdJw2Sg3aAvIGp/iS?=
 =?us-ascii?Q?IWuHyf1HKBFBiO5T6N7y2vl/146RAolTsqiH7Z0vpYpJFPtvIk1mPMaRCyqb?=
 =?us-ascii?Q?rOBkuT80M+T5btykWIM/zX+EhmLOWutllE+68Fs9lyNgPGerJ+51BN11/YBE?=
 =?us-ascii?Q?CfTF2LqUmAURbXepLN/k6rPfJTsSs5wZuxcY9FZiYEfNYxtzbm13bnsSxMDP?=
 =?us-ascii?Q?kNA8FkKzCYxvvYQeC61R0CWei9W8dwiAaUDMGAEmbB/c7l4lDU/En7rlv3AF?=
 =?us-ascii?Q?LLg6k9QMgwaBL8HspvucKUU+nmExIEA0GCiRPMcewegdcjGhoCsHh0ArNILf?=
 =?us-ascii?Q?+xZWmGhUTHvlQdUXoUe5bRnkLLZ9NMH+4G9pM3ZUmiHFIS6lZJkycWFeHDJy?=
 =?us-ascii?Q?kMXQmZyHcyWYz3/mIfOTYQ0Mvi9uNlWya10fGLqGJycBWlR3DBM2jmEKQ9NY?=
 =?us-ascii?Q?YTRiUgnGdgJWGLKB0LuXQo6oPpVPDLXIZtL5Mq0M228nsCew?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA1SPRMB0036.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e8344baa-977a-4ffd-6205-08df64aec48b
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 06:49:49.3976 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2uGO2EDMUz5laGEiu6t7QGDcFnanhqWE+PGpJvBFE6my6ySrLHM+e/rz2nAUR/OT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8295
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

This patch is :

Reviewed-by: Yifan Zhang <yifan1.zhang@amd.com>

-----Original Message-----
From: Yuan, Perry <Perry.Yuan@amd.com>
Sent: Friday, December 25, 2026 4:40 PM
To: Deucher, Alexander <Alexander.Deucher@amd.com>; Koenig, Christian <Chri=
stian.Koenig@amd.com>; Zhang, Yifan <Yifan1.Zhang@amd.com>; amd-gfx@lists.f=
reedesktop.org
Cc: Yuan, Perry <Perry.Yuan@amd.com>
Subject: [PATCH] drm/amdkfd: Add checkpoint callbacks for GFX12.0 MQDs

CRIU cannot dump a process that has a KFD queue on GFX12.0. The restore cal=
lbacks were added by "drm/amdkfd: implement restore_mqd callbacks for GFX12=
/12.1", which left checkpoint_mqd to a follow-up. GFX12.1 got its callbacks=
 since, GFX12.0 did not, so AMDKFD_IOC_CRIU_OP CHECKPOINT fails:

  amdgpu: Failed checkpoint queue_mqd (-95)
  amdgpu: Failed to dump CRIU ret:-95

Add checkpoint_mqd for the compute and SDMA queues, as on GFX11. The contro=
l stack is part of the CWSR area in user memory, which CRIU saves with the =
process, so get_checkpoint_info is not needed.

Fixes: b1f9601237d0 ("drm/amdkfd: implement restore_mqd callbacks for GFX12=
/12.1")
Signed-off-by: Perry Yuan <perry.yuan@amd.com>
---
 .../gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c  | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c b/drivers/gpu=
/drm/amd/amdkfd/kfd_mqd_manager_v12.c
index 1d9b4890909f..55cc2b5f02cc 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c
@@ -381,6 +381,15 @@ static int debugfs_show_mqd_sdma(struct seq_file *m, v=
oid *data)

 #endif

+static void checkpoint_mqd(struct mqd_manager *mm, void *mqd, void
+*mqd_dst, void *ctl_stack_dst) {
+       struct v12_compute_mqd *m;
+
+       m =3D get_mqd(mqd);
+
+       memcpy(mqd_dst, m, sizeof(struct v12_compute_mqd)); }
+
 static void restore_mqd(struct mqd_manager *mm, void **mqd,
                         struct kfd_mem_obj *mqd_mem_obj, uint64_t *gart_ad=
dr,
                         struct queue_properties *qp, const void *mqd_src, =
@@ -414,6 +423,18 @@ static void restore_mqd(struct mqd_manager *mm, void *=
*mqd,
        qp->is_active =3D 0;
 }

+static void checkpoint_mqd_sdma(struct mqd_manager *mm,
+                               void *mqd,
+                               void *mqd_dst,
+                               void *ctl_stack_dst)
+{
+       struct v12_sdma_mqd *m;
+
+       m =3D get_sdma_mqd(mqd);
+
+       memcpy(mqd_dst, m, sizeof(struct v12_sdma_mqd)); }
+
 static void restore_mqd_sdma(struct mqd_manager *mm, void **mqd,
                              struct kfd_mem_obj *mqd_mem_obj, uint64_t *ga=
rt_addr,
                              struct queue_properties *qp,
@@ -467,6 +488,7 @@ struct mqd_manager *mqd_manager_init_v12(enum KFD_MQD_T=
YPE type,
                mqd->mqd_size =3D sizeof(struct v12_compute_mqd);
                mqd->get_wave_state =3D get_wave_state;
                mqd->mqd_stride =3D kfd_mqd_stride;
+               mqd->checkpoint_mqd =3D checkpoint_mqd;
                mqd->restore_mqd =3D restore_mqd;
 #if defined(CONFIG_DEBUG_FS)
                mqd->debugfs_show_mqd =3D debugfs_show_mqd; @@ -514,6 +536,=
7 @@ struct mqd_manager *mqd_manager_init_v12(enum KFD_MQD_TYPE type,
                mqd->is_occupied =3D kfd_is_occupied_sdma;
                mqd->mqd_size =3D sizeof(struct v12_sdma_mqd);
                mqd->mqd_stride =3D kfd_mqd_stride;
+               mqd->checkpoint_mqd =3D checkpoint_mqd_sdma;
                mqd->restore_mqd =3D restore_mqd_sdma;
 #if defined(CONFIG_DEBUG_FS)
                mqd->debugfs_show_mqd =3D debugfs_show_mqd_sdma;
--
2.34.1

