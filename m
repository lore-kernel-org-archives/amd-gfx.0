Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62876606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 14:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=X0nP2yE7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 01A0211374A;
	Fri, 18 Dec 2026 14:40:05 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012023.outbound.protection.outlook.com [52.101.48.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E448311374A
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 14:39:58 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PToDxfLuHIKzibi8rrJUATdqe84yRHilpqfN+YvUgtdxp/ObA2OxCeuA0/L7X/ixxhqiAK4IO6F3Xj0jmXf1HUK/idxU7GwQUN9JE+7t+ru0S24slgwamD7lXtVZ+rM34xBjgwxWJNBOUHMFAYzk1NWA3uMHGP6kSMVXyvrloQQXlNcTyklH0z4taO7GKPjqPwFwIm1Ys6nUZAByeXtiZCiFjo7dwMViV9078z0oDfxbaVoHIKXniSuAeS6SNqF1P90BYQEUN2Wn0gSFOkl/goRSUI03nv5q9h4WMJIst0BYM8oxJgpj3zJ+00NPkfWRQya6kMs/jTpa5D+MgCGBbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lvg70GDhYp2RpxZw1Mylzhp04+835Aox4DQPFVOAS00=;
 b=MOwQfT26jDWZqWcFDwQhcweylkUthM7aFZz3kdSEKkqp7mtVJtZULvcMdGLJgpcWYKE/HesYx0AnOFdl2WBL23vyWui77iaagPcHqc6m5i0/U420YGO9ta5VFfYmI8Y/fih1RbGty6NeK9J/0F2GZAjEedvRpolMSJUUfdHODWAeSr6iRttRfT01qAcOYgzUcCpV01MYVPJHEZVjFTPBOddbojgQPXjHQVBR5faSYYKl+SDDyHzb6+343UDWK8wv8ismsqhTw0J8VY4lR2CnxbizYg5WvqvQuFER+QXOF9Qyf6zztVXtd4axuP9+O2bU1qzYz+3qTkt3MeQ75vsaow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lvg70GDhYp2RpxZw1Mylzhp04+835Aox4DQPFVOAS00=;
 b=X0nP2yE7EbdIgsGUyg4XNonDEIy0LW/tjxn9oIzUTchE11BD9w5fOFBpwge8ip9tz9p8zh+6fhwSMcFyWz2SZ8Vb0wqKb5AZKIlEvXxArJP4pg0yUXYlL5g5UWkQ11wbx5uMBjyEZryXHaEqxcVIU2G8oPuR/mbo+q3uO++tCAQ=
Received: from CY3PR12MB9631.namprd12.prod.outlook.com (2603:10b6:930:ff::6)
 by MW3PR12MB4458.namprd12.prod.outlook.com (2603:10b6:303:5d::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 14:39:53 +0000
Received: from CY3PR12MB9631.namprd12.prod.outlook.com
 ([fe80::3595:9a8c:8f99:4e55]) by CY3PR12MB9631.namprd12.prod.outlook.com
 ([fe80::3595:9a8c:8f99:4e55%5]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 14:39:53 +0000
From: "Liu, Shaoyun" <Shaoyun.Liu@amd.com>
To: "Sun, Yongqiang" <Yongqiang.Sun@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
Subject: RE: [PATCH] drm/amdgpu: Print mes_dbgext at log level
Thread-Topic: [PATCH] drm/amdgpu: Print mes_dbgext at log level
Thread-Index: AQHdjj4mu9Wc5lEd7katnEOE0aDIcrdi3q8Q
Date: Fri, 18 Dec 2026 14:39:53 +0000
Message-ID: <CY3PR12MB96311A01B516D5DB807FBBD3F45C2@CY3PR12MB9631.namprd12.prod.outlook.com>
References: <20261217154812.905884-1-Yongqiang.Sun@amd.com>
In-Reply-To: <20261217154812.905884-1-Yongqiang.Sun@amd.com>
Accept-Language: en-CA, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-18T14:39:28.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CY3PR12MB9631:EE_|MW3PR12MB4458:EE_
x-ms-office365-filtering-correlation-id: 65d06585-588b-434f-90ee-08df5d14c761
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|11063799006|56012099006|6133799003|3023799007|261009223027099003|38070700021|22082099003|18002099003|261022115727099003|261028144727099003|261021121427099003|261102123227099003|261026140227099003|261021123027099003|261022075727099003|261022105027099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info: oJ0NDUQli01zHvKb6onfiW6CwBoUG9DICtxd+TpzKBNkWmzUZCN5eNiwCXgIKOAW18he3xReIfwaKidm1RCRTOkfKDUqg+aFIZIC/V8VZ2bnd6DQgYOAbRifu1p1LdhvRselb8OSq/6M4Q8/b7mbWUfpsIeB8IAudopvsXwT4X5SlriPvXQc2nMAAJFeu8Fn8aUV2W3XhgC/4TKGKBclSmOA8DSgF+5JQxlWi5uNdB0dUvSh9y67d4CAjp89OcTlASOsyHjhozBEUpljpiS31qvMapOb9LXy7Sg7yMhDXQbsQw3So6gDGLjorgF7d4KRSF3vLy1wlWvFJ/C3uxRioZRXxhwmKs19SJVLpG6IPm0IULBJyOWYhZxYeFfTgYXrQDqKc0G6OoPEvsshGP6iMAVMIevMQCFDRQPEHc6LZ0HdFnSx9sK90mQBFeaC5mFzHE2GbOvlbrRpwS+0Axul6I8+UaJ3YPYcSTvvd9+YdblyO3N6AE9lcONmx4tvXk99ZPr9OfxXPy2TABm2VleKMot0UuV2BCt95ECYWiaVJPPmW/Q3BH6r3elpdFiOAFagYpzwSh9BfbEyT7EH4EM3o+oiwLenzmC+S+9Q6AarOzCv0aNiaxFVwYB08D9PTIqoGTri15duKLjwiePyEf1NP0urLRG2HZbFERlrig41kGukUOKg7HpamMoiWUELJte5VbBUdfCwAS9nLTvxemrq8I0FZQ1JYVe5ba+eJSrhsU8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY3PR12MB9631.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(56012099006)(6133799003)(3023799007)(261009223027099003)(38070700021)(22082099003)(18002099003)(261022115727099003)(261028144727099003)(261021121427099003)(261102123227099003)(261026140227099003)(261021123027099003)(261022075727099003)(261022105027099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?kqHwlk3NC6QXVZ1pJx74L6A7UOiAtgZ1m1tAc7T2FcQ97OiH8kI2UHNe216U?=
 =?us-ascii?Q?edhuR9OJEJQZKzjyN+crh3WEtOKLxRq+nOVxqpoO/UhaljDKXzVQ2LM1oRu/?=
 =?us-ascii?Q?E/mMLnNrx3LcgpojJ24C5nNSzZ7cF24LZCP/PZgNPBD5uWk1BUk0ToxurG/q?=
 =?us-ascii?Q?0pdfcyVf8mZehPaKY4Op+5Fu57223dVRQ0yuCTxzaS1NOBytBz2wOTcC7S/t?=
 =?us-ascii?Q?Y7FgIq+gl+I1XnhcxYLtGEax1trzjtltm4mtCdX0TrlEt2xaLkSTLi9vQSvP?=
 =?us-ascii?Q?1tB+AHL82+JfI23M3EBQ4mdenkAnIGH7xSLrQYRtMgttwT5yWFGLoFNN7og3?=
 =?us-ascii?Q?l3x62w7Y8kAFPjoNmk26uva59gUB+k0y/vvyN/mUu2/9ZD4ypSyCy6oFAGf7?=
 =?us-ascii?Q?JTXdZBGbKk3vArXCaFHm0WTsbTkVL4l0z82GB1iDhN4q7SId+SPxZhfWCqAw?=
 =?us-ascii?Q?gIj4cldlK6ECBFM5V0+rv3VZh/kJh65pD16/HsUCp1OfpNKA5IsrjXNLQPUT?=
 =?us-ascii?Q?dHrnxyWx4qmrPGAGu2Wb/w5GxuS0r0oz8kdfMKHI1VV/tJj9lN9SLZEBkiqW?=
 =?us-ascii?Q?K3Vw6OMBto6QqY7oitdLSQPR2SQWWU7oYTg6IxdlQOuqGSdoJ+fii95lIa02?=
 =?us-ascii?Q?PB37eGhg+ycE0sX/PSBpBK9jkf7l3Q1xrsOMH4lEVBJFGM71n0HEXJ3+bxOF?=
 =?us-ascii?Q?iAM3d+3u/uzMrHYTCknfEMtscYsCH64GgxBDOiKeeA1KL1AsTHnB7LATadAW?=
 =?us-ascii?Q?GvrbYSt+shSiIX5A/wHgffRO5Ixwe9FrFRapLB/67ssYuz5kVDcdqlaSCErM?=
 =?us-ascii?Q?meQVhS8DnPFiPFGnT3S10v6gtTkcMornk9+TWqFAUQaBAPaa/iqnksXM2SOx?=
 =?us-ascii?Q?3SgbL7VK8q5lAeb0MFy3Ex5uXL40zIn194r0NTI7TWt+iEOOw/QAVpTSoB+n?=
 =?us-ascii?Q?3Qa7tB1crEHoz3C4eVdvuHX0E0ZLQPiMJNBmREA8/9B02e6J/jXgy88cePQg?=
 =?us-ascii?Q?0r7Pl+JMTbgx73IPKvMhXFPY2Qw86PJDq4hFBj2punTvKWXwR9U1J2k2GvZ7?=
 =?us-ascii?Q?/yjpOIDGqwWnmM/dkE7VHF/vXdwhhVC40urtusmLrTRB2xARN2M01Ctd3UQk?=
 =?us-ascii?Q?n9wihtx8nLJ+5VyZMhvov0gk3ML65dCpU5v/5SPZQkzg0Xe3k+jshT7SLJAY?=
 =?us-ascii?Q?KcC9trW37A2S0frrMlesFt6NlrBY60ihiAjSwxfTjqDc1jS1BadCdugr1dxk?=
 =?us-ascii?Q?HGkVi/al7VI+ZkC7ZwTO0trpfpfP7EvQ+9V9FBd8zcE7XoWRyHVw2cP5SM8t?=
 =?us-ascii?Q?srwsH9PwvBkcSAjAeJd2vaSr+3NXkyVL7IhY0ADn+Tzk/4IgtlBOSfQMnfWn?=
 =?us-ascii?Q?pjaUtpAGnYPPls4uiKO7itYiAjnjvPhvXsXgXenqPzeCqb4OqA2yw9z7Jqwm?=
 =?us-ascii?Q?XG0Gu7gkQ8/ot4THFFsIYupmbh/uxll5nZH6xrDQ0UFNCAroX3CrbPPkr1AJ?=
 =?us-ascii?Q?wj5iDz5bedhc+GAF1KF7FjgxXUaysdab8SsHJ5WToinJuAx9McH/PwHkAiRa?=
 =?us-ascii?Q?FM0RtPn01tTvmOtYxwKoo5pbTjXUfCKAOoKLa30qT6jG9czGUJNhPCUsLLR7?=
 =?us-ascii?Q?/43MrsQVmgzEKdcFy7fcYQIjMTM20hFNogs4RlCq/uGcfmU7ygWaXa0KbQxQ?=
 =?us-ascii?Q?aVsGAtHe/l7DxFK/1OaPeBl2U8+y/F4aocNhpemA9wDjVtTQ?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CY3PR12MB9631.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 65d06585-588b-434f-90ee-08df5d14c761
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 14:39:53.5011 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3DlFDlBfZgwl7XAIbijpmrsGUWhvZq5ZOH26HTaYHlXJ00wmOuO71MmH9APowr4/wGCnVSzKqlajOwvGLKjV/Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4458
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

Looks good to me now , you can add me  as RB .

Regards
Shaoyun.liu

-----Original Message-----
From: Sun, Yongqiang <Yongqiang.Sun@amd.com>
Sent: Thursday, December 17, 2026 10:48 AM
To: amd-gfx@lists.freedesktop.org
Cc: Liu, Shaoyun <Shaoyun.Liu@amd.com>; Sun, Yongqiang <Yongqiang.Sun@amd.c=
om>
Subject: [PATCH] drm/amdgpu: Print mes_dbgext at log level

The MES firmware debug extension now sends a severity with each text messag=
e. The driver printed every item at info, so firmware errors and warnings l=
ooked the same as routine trace.

Byte 7 of the 8-byte log item header holds 0x80 | LOGLEVEL_* (0 emerg throu=
gh 7 debug). The driver prints each text item with dev_printk() at that lev=
el, so dmesg shows the firmware severity.

Items whose level is at or above console_loglevel are dropped before they a=
re printed, so they never enter the kernel log buffer. This is the same cut=
off the console uses. With the default console_loglevel of 4, only emerg th=
rough err are logged. Because the drop happens in the driver, raising conso=
le_loglevel later does not bring back lines that were already drained and d=
ropped.

Items from firmware that predates byte 7 leave it clear. For those, the dri=
ver falls back to the record type: ASSERT is printed as err, HALT as crit, =
and other text as info. With the default console_loglevel, those info lines=
 are dropped.

Byte 7 is not covered by the item signature, so item validation is unchange=
d. Update the item layout comment to describe byte 7 and what the signature=
 covers.

Requires the matching mes_aux firmware change that sets byte 7. Without it,=
 the fallback above applies to all items.

Signed-off-by: Yongqiang Sun <Yongqiang.Sun@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c | 79 ++++++++++++++++++-------
 1 file changed, 59 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c b/drivers/gpu/drm/amd/=
amdgpu/amdgpu_mes.c
index 504cfa0229464..85030afde9ba8 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
@@ -22,6 +22,7 @@
  */

 #include <linux/firmware.h>
+#include <linux/kern_levels.h>
 #include <linux/kthread.h>
 #include <linux/pm_runtime.h>
 #include <linux/delay.h>
@@ -110,7 +111,6 @@ static inline u32 amdgpu_mes_get_hqd_mask(u32 num_pipe,

 static void amdgpu_mes_userq_notify_unmap_work_handler(struct work_struct =
*work);  static void amdgpu_mes_dbgext_work_fn(struct work_struct *work);
-
 static int get_num_queues_per_xcp(struct amdgpu_device *adev, int num_xcps=
)  {
        int i, num_xcc =3D adev->gfx.xcc_mask ? NUM_XCC(adev->gfx.xcc_mask)=
 : 1; @@ -1390,8 +1390,13 @@ void amdgpu_mes_userq_queue_unmapped(struct am=
dgpu_device *adev)
  * relative to the zone start and wrap from buffer_size back to header_siz=
e.
  * Every log item begins with an 8-byte header: type, xor-signature, a 24-=
bit
  * big-endian length (total item size including the header, in bytes[2..4]=
),
- * then level, seq and a reserved byte.  Zone 0 carries human-readable tex=
t
- * (printed to dmesg); other zones carry binary event/interrupt/api record=
s
+ * then call-stack depth, sequence, and a kernel log-level byte.  Byte
+ 7 is
+ * 0x80 | LOGLEVEL_* (0 emerg ... 7 debug), the same value Linux dmesg use=
s.
+ * The driver prints the line at that level if it is more severe than
+ * console_loglevel (level < console_loglevel).  Older firmware leaves
+ byte 7
+ * clear; those lines fall back to the record type.  The signature
+ covers
+ * bytes 0 and 2..6 only, so byte 7 does not affect it.  Zone 0 carries
+ * human-readable text; other zones carry binary event/interrupt/api
+ records
  * (types 0x93..0x95) that are not text and are skipped.
  *
  * The driver seeds only the total buffer size in the first dword; the fir=
mware @@ -1399,6 +1404,8 @@ void amdgpu_mes_userq_queue_unmapped(struct amd=
gpu_device *adev)
  */
 #define MES_DBGEXT_ITEM_HDR_SIZE       8
 #define MES_DBGEXT_MAX_ZONES           8
+/* Byte 7: 0x80 | LOGLEVEL_*.  Bits 2:0 are the dmesg level, untranslated.=
 */
+#define MES_DBGEXT_KLOG_VALID          0x80

 /*
  * mes_aux option word (struct MesExtConfig) layout, which differs from th=
e @@ -1441,12 +1448,51 @@ static const char *mes_dbgext_pipe_name(u32 pipe)
        return pipe =3D=3D AMDGPU_MES_SCHED_PIPE ? "0" : "1";  }

+/*
+ * Byte 7 is 0x80 | LOGLEVEL_*.  The low bits are the dmesg level and
+are
+ * printed as-is.  Images that predate that byte leave it clear; fall
+back
+ * to the record type so those lines stay visible.
+ */
+static int mes_dbgext_kern_level(u32 type, u8 level_byte) {
+       if (level_byte & MES_DBGEXT_KLOG_VALID)
+               return level_byte & LOGLEVEL_DEBUG;
+
+       switch (type) {
+       case MES_DBGEXT_MSG_ASSERT:
+               return LOGLEVEL_ERR;
+       case MES_DBGEXT_MSG_HALT:
+               return LOGLEVEL_CRIT;
+       default:
+               return LOGLEVEL_INFO;
+       }
+}
+
+/* KERN_* string for each LOGLEVEL_*, indexed by level (0 emerg ... 7
+debug). */ static const char * const mes_dbgext_kern_levels[] =3D {
+       [LOGLEVEL_EMERG]   =3D KERN_EMERG,
+       [LOGLEVEL_ALERT]   =3D KERN_ALERT,
+       [LOGLEVEL_CRIT]    =3D KERN_CRIT,
+       [LOGLEVEL_ERR]     =3D KERN_ERR,
+       [LOGLEVEL_WARNING] =3D KERN_WARNING,
+       [LOGLEVEL_NOTICE]  =3D KERN_NOTICE,
+       [LOGLEVEL_INFO]    =3D KERN_INFO,
+       [LOGLEVEL_DEBUG]   =3D KERN_DEBUG,
+};
+
 static void mes_dbgext_print_item(struct amdgpu_device *adev, int xcc,
-                                 int pipe, u32 type, char *text)
+                                 int pipe, u32 type, u8 level_byte, char *=
text)
 {
-       size_t n =3D strlen(text);
+       size_t n;
+       int level =3D mes_dbgext_kern_level(type, level_byte);
        char pfx[12] =3D "";

+       /* Drop lines that would be suppressed at the current console_logle=
vel. */
+       if (level >=3D READ_ONCE(console_loglevel))
+               return;
+
+       n =3D strlen(text);
+
        /* Normalize to exactly one trailing newline: the gfx11 firmware ap=
pends
         * one to the text, the gfx12/mes_aux firmware does not.
         */
@@ -1457,22 +1503,15 @@ static void mes_dbgext_print_item(struct amdgpu_dev=
ice *adev, int xcc,
         * one region is being logged, so single-region output is unchanged=
.
         */
        if (adev->mes.dbgext_num_pipes > 1)
-               snprintf(pfx, sizeof(pfx), "(%d,%s)", xcc,
+               snprintf(pfx, sizeof(pfx), "(%d,%s) ", xcc,
                         mes_dbgext_pipe_name(pipe));
        else if (adev->mes.dbgext_num_xcc > 1)
-               snprintf(pfx, sizeof(pfx), "(%d)", xcc);
+               snprintf(pfx, sizeof(pfx), "(%d) ", xcc);

-       switch (type) {
-       case MES_DBGEXT_MSG_ASSERT:
-               dev_err(adev->dev, "[mes_dbgext] %s ASSERT %s\n", pfx, text=
);
-               break;
-       case MES_DBGEXT_MSG:
-               dev_info(adev->dev, "[mes_dbgext] %s %s\n", pfx, text);
-               break;
-       default:
-               dev_warn(adev->dev, "[mes_dbgext] %s %s\n", pfx, text);
-               break;
-       }
+       /* Unlike dev_printk_emit(), dev_printk() adds the "amdgpu <bdf>:" =
prefix. */
+       dev_printk(mes_dbgext_kern_levels[level], adev->dev,
+                  "[mes_dbgext] %s%s%s\n", pfx,
+                  type =3D=3D MES_DBGEXT_MSG_ASSERT ? "ASSERT " : "", text=
);
 }

 /*
@@ -1517,7 +1556,7 @@ static void mes_dbgext_process_zone(struct amdgpu_dev=
ice *adev, u8 *zbase,
                type =3D hb[0];
                len =3D ((u32)hb[2] << 16) | ((u32)hb[3] << 8) | hb[4];

-               /* sign =3D xor of all header bytes except the sign byte it=
self. */
+               /* sign =3D type ^ len ^ depth ^ seq.  Byte 7 (kernel log l=
evel) is not
+covered. */
                if ((u8)(hb[0] ^ hb[2] ^ hb[3] ^ hb[4] ^ hb[5] ^ hb[6]) !=
=3D hb[1] ||
                    len <=3D MES_DBGEXT_ITEM_HDR_SIZE ||
                    len > MES_DBGEXT_MAX_ITEM_SIZE || @@ -1543,7 +1582,7 @@=
 static void mes_dbgext_process_zone(struct amdgpu_device *adev, u8 *zbase,
                        mes_dbgext_buf_read(zbase, buffer_size, hdr_size, r=
ptr,
                                            item, len);
                        item[len] =3D '\0';
-                       mes_dbgext_print_item(adev, xcc, pipe, type,
+                       mes_dbgext_print_item(adev, xcc, pipe, type, hb[7],
                                (char *)item + MES_DBGEXT_ITEM_HDR_SIZE);
                }

--
2.43.0

