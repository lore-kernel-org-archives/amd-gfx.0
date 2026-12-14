Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A4D4606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 04:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pGtppw5B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB76710E09B;
	Mon, 14 Dec 2026 04:21:09 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011025.outbound.protection.outlook.com [40.107.208.25])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6DF9410E09B
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 04:21:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zDzhX9kYCeQoN2daof6uvNF7CPtFB3rTN5ZmlJgzwo/DBYoBAwmqqlLzNx8hheQF4CC7ui7JnQNJuVxHJHvXA5rMeL6Rggiut7By6/vqegMpwl0PbTzlYLg+6NmPiuEgcARwupYPVV06Gvt8IfkH2+GWBH1r4xWpyWBoJXrJSM3xUFRGLemOOiwChw7dIYTfV+nn0SNWRbOtDoxbqI3M/LlxZ7At0RHEHv2j976/OM01Bbz6gENOMVRoaL64pT0VmAlFtVCf9R2Vyn5pzq3jHPo0JsiT8xzk5WM9bc71tkMu5OxsFQzM/BMv/V1Zvi3/3xAmQ1tUc+5aoy0U9IISig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jXuEVNnmhomEc2LZeC4RnuxvyjYHM+7DKXwrSzcVpAo=;
 b=BTLMsh6VJxuXV/l39RHQ3T3v4qZdRXPZiA3qjbOMtG4bKEYMS/3200t8MRsDDdrYpWU43H4Xeefs/mWpOXs+kBRv1XU0uo8odjA9SuEc+EXIXTLKu+d4Sijlp4l+z8fx7zWiz6i6Pagq5yLkQEFcErX4KcVrrST1vm5ySszg4hFaVvPHEK/2jKrrHtm1JjkTryEX3hsDFja2UjzMEr07yI1Snx2KhWAtD/AMvAxEth0+iwbw1zWTN21nMqYmdejio5i/jsQEv8DX50/16xwLoMnB8rti5yvOqwtSmmeqaOG4OxKupje2g9IVB8an8qGqKszAoJIMTLQC6ZPS/UgHmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jXuEVNnmhomEc2LZeC4RnuxvyjYHM+7DKXwrSzcVpAo=;
 b=pGtppw5BFXkLBATkAQHUp7K5HEVm10OIAUKEh/vJqQG293hmqd7KnIqc5Fw3DWMqbCZYU16BOrHQpi0XTH/6DOVkH7Zr5NWQjpEEYZxE+L8Z6ezcEMWpodbPjiHaLTleveAxrSRXWV9hwaEI/zKZ35+HbRChvCDvZR+S5azcbFE=
Received: from PH0SPRMB0091.namprd12.prod.outlook.com (2603:10b6:510:2a3::9)
 by DM4PR12MB6445.namprd12.prod.outlook.com (2603:10b6:8:bd::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 04:20:58 +0000
Received: from PH0SPRMB0091.namprd12.prod.outlook.com
 ([fe80::6a7e:1c1f:2fec:2f46]) by PH0SPRMB0091.namprd12.prod.outlook.com
 ([fe80::6a7e:1c1f:2fec:2f46%6]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 04:20:58 +0000
From: "Zhang, Yifan" <Yifan1.Zhang@amd.com>
To: "Yuan, Perry" <Perry.Yuan@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Koenig, Christian" <Christian.Koenig@amd.com>,
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Subject: RE: [PATCH] drm/amdkfd: optimize runlist updates when eviction leaves
 queues unchanged
Thread-Topic: [PATCH] drm/amdkfd: optimize runlist updates when eviction
 leaves queues unchanged
Thread-Index: AQHdh6uEJSf0NqQ4xU+jIc8vMJ/X/7db9ZLw
Date: Mon, 14 Dec 2026 04:20:58 +0000
Message-ID: <PH0SPRMB0091DE0108E58EE345E5B7A1C1502@PH0SPRMB0091.namprd12.prod.outlook.com>
References: <20261209070318.231348-1-perry.yuan@amd.com>
In-Reply-To: <20261209070318.231348-1-perry.yuan@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Enabled=True;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SetDate=2026-12-14T04:20:38.0000000Z;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Name=AMD Public
 v26; MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_ContentBits=3;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Method=Privileged
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0SPRMB0091:EE_|DM4PR12MB6445:EE_
x-ms-office365-filtering-correlation-id: 5af4141e-05d7-44d3-3897-08df5999a76c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|10067099003|6133799003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261022075727099003|261022105027099003|261021123027099003|261026121527099003|261009223027099003|38070700021|11063799006|56012099006|18002099003|22082099003;
x-microsoft-antispam-message-info: xTgoxHD+VftEeDbLxEQvGW3VfdsYVIB3Nmma51YqIITIZj+pquei0Sv4bpGjHrRg6x4/ByGsWOnSW6eLeVT88GoyLbjo7//ZcZgPGcHL+JHjiz628hPv0SevI6AwCXeilccRzc1b2meGq7pJT1NmD4bejpRmQ8SQMjI9uGAOUf8RNlqDCA5kvQVB3IFjdGXEyd2iJcyxQaB+TCUBmaWZWvOI3Txt/w7nDUkzKkePC3P3hFBJnorO/ilaj75pSraJ5gM5TadRockojtH9UlOrCz9JDuSO7hdfwLg8JmAaOtJ6W++mgx+UXviKPJIfX54S5SpcMKy0SzXThIiP1nWRadm48VzXNG3g8zXLlupTZNobQKSc4Ossj/bsJaKZ9+U0t+qKCfBYEu8MqP6s9ms2Rw60y0pk/FN+ZBjpqN6Beim4VX3ipflKQ5GkW+tLfkUrOCvkrQxqTN7AUoRB2ZS/bbnO2UJVmZ1nsd1EZiDbVH9B6UpjdmpwmOgk/9J59101zEYyy4yKStClKJaDQBfzXj2ehhP+r3q5DYU6oG8vwJVwAKfzSqimgwMBiHdgL3HGA/8ML2MR+tV182oph34S0grsmO7X6bfq57Zn8/umaYdn72UWIE9PYmDdHsn3IgipLAfYHjTEW8zv4GDlRQHKykOXxjlOe5WQUlwLpkIFCGRz4CPkbY5vTJ6e3VAjpWq3TlE8i5BwQPf4yVEp4QtK3drKcOe3hSBdE25ihBHOgLg=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0SPRMB0091.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(10067099003)(6133799003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261021123027099003)(261026121527099003)(261009223027099003)(38070700021)(11063799006)(56012099006)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?whXlUzfTSPWhprL8BM0sQ3Kh2WHKZtIyPVLW8qhiFMvN1paBOog5ER0bCa+W?=
 =?us-ascii?Q?IprmHA+JkVjPI9nzbl86h4wMGCb1rf8Knz4u+6mShAbMDmDUqJrOMsWnLOV1?=
 =?us-ascii?Q?pu6Tn3guZdKzczUTcJSlxwemqvC6Yapq3rXbcWdksNeNYr97lCcYZDYy0ul2?=
 =?us-ascii?Q?RQd2ZRjU2rbNOdpoXVCR7RF2YwRgZn9ylPtlPW65wqsQzaBHMxILQLlc3ln+?=
 =?us-ascii?Q?yBZdyLTW3Ln+Tqqw4v4HfJffjftON8owqwdYtmZPKSX9vp/m+7uVV+8kIDCd?=
 =?us-ascii?Q?k32lvGwdQ2g0M5PQ278q9w286GMF/ma0+34dD1m1kTWJqXgtJuWDZOF6MRpF?=
 =?us-ascii?Q?4VMr7F2ALZJsj6K70Ld4XDsDvuOJ9U/CcsRUXGiL2hmqlbY+EHuB1I5TZl8H?=
 =?us-ascii?Q?2WQBz3Z855yZ1W4Yei8P+E0xXM4X27Hr6YvlQfEU6sAz1G+3hayOfqHq5LLK?=
 =?us-ascii?Q?n/6j8/tL0bwwTOqRmBLLrSpyjSX5dg0j02D6eN1d/y4ZVJDrT9ZzhUrVmpFf?=
 =?us-ascii?Q?xCDfp/4LUvRlvelh+HiOS7ODd0dN2ZwA6RifBRA0iNBDSWi1jw1l3nJrDyQ4?=
 =?us-ascii?Q?WqFaVSDGyebS7H4Bezuwh0J5HouA8uZ6+Cfq89k23cKKKkmiPLEnW/uG7w3D?=
 =?us-ascii?Q?bciYcjw19ebJ8BFOePeRibT6rYPv+2mePyeF77MQFtMzfFwVkbd6+VFsG/JD?=
 =?us-ascii?Q?mbPuDIMbFSBdYPtlNobn8zZ7mYglenoj5s6vs/Zaz2AgKDPxf5VQivkORqsL?=
 =?us-ascii?Q?KPZu4hxsvzsSTG+GsMziUNccqpE2U988BbGhsVWZXbfQf9zkM/XcJl/7Rzsl?=
 =?us-ascii?Q?9v+l1epftTn5aqSpSqInHCfCymrlin+se8KMiM9PtRtHJ2nBbvnVno8PruPl?=
 =?us-ascii?Q?/HvjSo4ga9JibjqeXEPwDMlelYKmwUzIWDaf3cSbNxeJm9C0oVNpNIynqdVO?=
 =?us-ascii?Q?8Bmqgw3VUckrGCblsqZHa7LFO5YBEHDpNhck9f3UieskflqvukzdTyB6HEh8?=
 =?us-ascii?Q?+TelEK8VTkLWgtwAKCGb2ir3FZJKoTDbO7+66x2QYWgTeS30eEYssSDanpZO?=
 =?us-ascii?Q?jzW0Fmw5EB/53A7xY6x6gPTYN5AaF/77YFTrjQmWCsAtH6PjCgj6Smu9ppEo?=
 =?us-ascii?Q?vzboMOEnQkyPcQy1IUIjw8XHQhdluO7ctxstCw1uwujpGusgkWiWn8uV0D6t?=
 =?us-ascii?Q?W+bYi3Q3Ih1CNGDci6ORfGhZ5FWt1wBO/1BfdYKzITmEY3XBiZEzq49BxehB?=
 =?us-ascii?Q?jh7xc2yK703LDbk9sDwWwdoB1mNGJaR2RGvIBEFJBB1X6/jAHTfkwu6MxImU?=
 =?us-ascii?Q?oS6/QPvIB8lVdLpcxkog5nwf7sICojPyhDpx4T0IAhSIk5hwVXkfBX1bvTUm?=
 =?us-ascii?Q?hgafSmqHvmxi+LdYYUKi3DKXduPBSQbaCB9yhBBCcLukjV2J9yIu7wg0hPb8?=
 =?us-ascii?Q?hjnqVMnk1et9MoqlRWK6qBlNMkf5ZMzXEa2AdzdpkgGMbi3Ckur6iu/aHsG9?=
 =?us-ascii?Q?gjrvEHVlYlJxoTi+xVbyqNWNjILHh0jkFOOviYWfR813e+wDnVYiRpUrWtAJ?=
 =?us-ascii?Q?ONRbbMAatFcjYm1zr+/v4/cg1/SSswa1g0eDbacjU8KJR3klRlaZ1ReZLDlu?=
 =?us-ascii?Q?jDn7iryC3dgZUqFVogB6bPrRXisie1uvbpyLEvU6xe6/GZVIOZLWT7aXF4SS?=
 =?us-ascii?Q?/hJTv4HtLNBkP3hQ8Ry2OUZ9/FM=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0SPRMB0091.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5af4141e-05d7-44d3-3897-08df5999a76c
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 04:20:58.2633 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /dobIx5dt+5w+DlKmddaLdehSrzbX4KxinvITulFaiR1QXBhfcH+JrvsySg2lKb5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6445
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Public

This patch is :

Reviewed-by: Yifan Zhang <yifan1.zhang@amd.com>

Best Regards,
Yifan

-----Original Message-----
From: Yuan, Perry <Perry.Yuan@amd.com>
Sent: Wednesday, December 9, 2026 3:03 PM
To: Deucher, Alexander <Alexander.Deucher@amd.com>; Koenig, Christian <Chri=
stian.Koenig@amd.com>; amd-gfx@lists.freedesktop.org
Cc: Zhang, Yifan <Yifan1.Zhang@amd.com>; Yuan, Perry <Perry.Yuan@amd.com>
Subject: [PATCH] drm/amdkfd: optimize runlist updates when eviction leaves =
queues unchanged

A KFD process has a process-device (pdd) for every GPU it has opened, but i=
t usually has active queues on only some of them.
kfd_process_evict_queues() and kfd_process_restore_queues() walk all pdds.
With HWS (non-MES), evict_process_queues_cpsch() and
restore_process_queues_cpsch() always call execute_queues_cpsch(), which un=
maps every dynamic queue on the device and resubmits the runlist. This also=
 happens when the process has no active queue on that device, where the run=
list content does not change.

On a multi-GPU node, evicting one process (userptr or SVM MMU notifier, TTM=
 eviction) therefore preempts the queues of unrelated processes on all the =
other GPUs, once on eviction and once on restore, and the evicting context =
waits for one HWS round trip per GPU.

Only execute the queues when the eviction deactivated a queue or the restor=
e activated one. The debugger case keeps the unconditional update.
qpd->page_table_base is still refreshed on restore and is used by the
next runlist that is built for the device.

Benchmark: cross-GPU USERPTR invalidation interference The aggressor opens =
all 8 GPUs, with an active queue only on GPU 0.
It invalidates a registered 4 KiB USERPTR page using MADV_DONTNEED at a req=
uested 200 Hz; restoration can coalesce requests. Independent victims on GP=
U 1 or GPUs 1-7 run synchronous rocBLAS FP32 SGEMM in private VRAM. Control=
 retains GPU setup, hipHostRegister and the CPU write schedule, but omits M=
ADV_DONTNEED.

B =3D original driver without the optimization; P =3D patched driver.
Each trial measures 60 s after warmup, with tracing disabled.
Medians of 5 repeats per condition for 1 GPU, N=3D1024; 3 otherwise.

Throughput (GEMM/s; higher is better):
Workload         B control    B evict  P control    P evict    Gain
-------------------------------------------------------------------
1 GPU, N=3D1024       7840.1     6439.1     7843.1     7851.5   21.9%
7 GPUs, N=3D1024     55384.5    50199.4    55000.3    54584.2    8.7%
1 GPU, N=3D4096        157.0      123.3      157.1      157.1   27.3%

P99 host latency (us; lower is better):
Workload         B control    B evict  P control    P evict    Drop
-------------------------------------------------------------------
1 GPU, N=3D1024       190.97     589.83     191.54     191.30   67.6%
7 GPUs, N=3D1024      157.28     594.17     177.65     190.01   68.0%
1 GPU, N=3D4096      6460.18    8807.98    6376.16    6376.87   27.6%

Signed-off-by: Perry Yuan <perry.yuan@amd.com>
---
 .../drm/amd/amdkfd/kfd_device_queue_manager.c | 27 ++++++++++++++-----
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c b/driver=
s/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
index cf2cd4b6a7774..0ea70f02cde57 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
@@ -1465,6 +1465,7 @@ static int evict_process_queues_cpsch(struct device_q=
ueue_manager *dqm,
        struct queue *q;
        struct device *dev =3D dqm->dev->adev->dev;
        struct kfd_process_device *pdd;
+       bool runlist_changed =3D false;
        int retval =3D 0;

        dqm_lock(dqm);
@@ -1496,6 +1497,7 @@ static int evict_process_queues_cpsch(struct device_q=
ueue_manager *dqm,

                q->properties.is_active =3D false;
                decrement_queue_count(dqm, qpd, q);
+               runlist_changed =3D true;

                if (dqm->dev->kfd->shared_resources.enable_mes) {
                        retval =3D remove_queue_mes(dqm, q, qpd); @@ -1519,=
11 +1521,16 @@ static int evict_process_queues_cpsch(struct device_queue_ma=
nager *dqm,

        if (!dqm->dev->kfd->shared_resources.enable_mes) {
                pdd->last_evict_timestamp =3D get_jiffies_64();
-               retval =3D execute_queues_cpsch(dqm,
-                                             qpd->is_debug ?
-                                             KFD_UNMAP_QUEUES_FILTER_ALL_Q=
UEUES :
-                                             KFD_UNMAP_QUEUES_FILTER_DYNAM=
IC_QUEUES, 0,
-                                             USE_DEFAULT_GRACE_PERIOD);
+               /* Resubmitting the runlist preempts the queues of every
+                * process on this device. Skip it if this process had no
+                * active queue here, because the runlist is unchanged then=
.
+                */
+               if (runlist_changed || qpd->is_debug)
+                       retval =3D execute_queues_cpsch(dqm,
+                                       qpd->is_debug ?
+                                       KFD_UNMAP_QUEUES_FILTER_ALL_QUEUES =
:
+                                       KFD_UNMAP_QUEUES_FILTER_DYNAMIC_QUE=
UES, 0,
+                                       USE_DEFAULT_GRACE_PERIOD);
        }

 out:
@@ -1680,6 +1687,7 @@ static int restore_process_queues_cpsch(struct device=
_queue_manager *dqm,
        struct device *dev =3D dqm->dev->adev->dev;
        struct kfd_process_device *pdd;
        uint64_t eviction_duration;
+       bool runlist_changed =3D false;
        int retval =3D 0;

        pdd =3D qpd_to_pdd(qpd);
@@ -1714,6 +1722,7 @@ static int restore_process_queues_cpsch(struct device=
_queue_manager *dqm,

                q->properties.is_active =3D true;
                increment_queue_count(dqm, &pdd->qpd, q);
+               runlist_changed =3D true;

                retval =3D dqm_repin_mqd_bo(dqm, q);
                if (retval) {
@@ -1731,7 +1740,13 @@ static int restore_process_queues_cpsch(struct devic=
e_queue_manager *dqm,
                        }
                }
        }
-       if (!dqm->dev->kfd->shared_resources.enable_mes)
+       /*
+        * Keep the unconditional runlist update for debug processes. Other=
wise,
+        * if no queue became active, defer the updated PD base to the next
+        * runlist submission.
+        */
+       if (!dqm->dev->kfd->shared_resources.enable_mes &&
+           (runlist_changed || qpd->is_debug))
                retval =3D execute_queues_cpsch(dqm,
                                              KFD_UNMAP_QUEUES_FILTER_DYNAM=
IC_QUEUES, 0, USE_DEFAULT_GRACE_PERIOD);
        eviction_duration =3D get_jiffies_64() - pdd->last_evict_timestamp;
--
2.34.1

