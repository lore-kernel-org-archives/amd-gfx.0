Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDE51606A690
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 01:10:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OcAaO1Pq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 778E610F16E;
	Fri, 18 Dec 2026 01:10:52 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012018.outbound.protection.outlook.com
 [40.93.195.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 816BC10EB0A
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 01:10:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=flNTaKkgJLJpHVM71FrbDc989RnZPoyVbF1LfykfrrdST366YkohZWit1/lgEvh/7VDjvS3kJjFWkOjsYbEPG/THRPUGCIXxdhIjhhOudmduvWAV5cHONL99AiSGDZZMY03rUSbyvsadopLodD4FjQwnTwOhUybGREEXiUvFiZ6pgzDBI4uWRoJ5q2Fikoug4WB77y2ZeabAR1Mf2C2lx2m5fpY/Jd9y/mynsP1Lbz6ImmCAXGDENVV8rWUlzL+DfgwiBYsFQ8Se2LVAk7FNW/F9eybMM6VfuhRGUbWboZLegiFdvjVDf02l+XP6b3UycDzihd4wJX0RNX/KnrWiRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dmCiieORgE3MXHbYQ7pmBvEwrNM5HfLEHl07tiFDTMs=;
 b=ZdvnrBSjAylS/GacBySYvXX4JSfkzZZuUggACnNsDwsBqrJWIHQXpWBjfxx09IDJPZCAgTQpUmarW7m5cEpYpDoIuAcO46SUG4BCVdiRrkPiPTM07BfTZQ3SNmO6ujKwdv47mFn7e7OaW5+BbZUD+IwSG0AKoH8nMCXsEtQ874R8czdtSdpfeIT2ETadS/2fkHqfajbYlQbzEhaN5XPzdCWPw6TYjiFr5ZMZbwd0IA2Q7LzXv0xk03EkbhY4HigXuQobrOKMovP3mhewAlF9Ow2cPjiZIc9BZQPeDt5SjTUlSr9iRHw4/vOHTuQO+yuYTv7e05Za0860H35aZv+0eQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dmCiieORgE3MXHbYQ7pmBvEwrNM5HfLEHl07tiFDTMs=;
 b=OcAaO1Pqk11XXWZ9lYGjWodSICQDF+gZ1scs40A+33PyFf6lUK9BFjcPgZhBDjmBcmGnun4wFNLqWF4C4X9TZq/raQoXgJBp3WokA5mWBfqdn4gVREVhyVuMoFe824ReXR+0IL2h2bgmFd4V1QuyT5wKqvhhvhlWkc900CXbrT4=
Received: from MN2PR20CA0053.namprd20.prod.outlook.com (2603:10b6:208:235::22)
 by PH0PR12MB7094.namprd12.prod.outlook.com (2603:10b6:510:21d::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 01:10:41 +0000
Received: from BN7PEPF000000A0.namprd04.prod.outlook.com
 (2603:10b6:208:235:cafe::7f) by MN2PR20CA0053.outlook.office365.com
 (2603:10b6:208:235::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 01:10:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN7PEPF000000A0.mail.protection.outlook.com (10.167.248.152) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 01:10:40 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 19:10:40 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <Pratik.Vishwakarma@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, <Christian.Koenig@amd.com>,
 <Alexander.Deucher@amd.com>, <Leo.Liu@amd.com>, <Boyuan.Zhang@amd.com>,
 <David.Wu3@amd.com>, <Benjamin.Cheng@amd.com>, <Yinjie.Yao@amd.com>,
 <Suresh.Guttula@amd.com>, <Lijo.Lazar@amd.com>
Subject: Re: [PATCH v13 02/10] drm/amd/pm: add NVE slice power control
Date: Thu, 17 Dec 2026 20:10:25 -0500
Message-ID: <20261218011025.2653077-1-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <CYXPR12MB9443F8A494E8B118D5413889805D2@CYXPR12MB9443.namprd12.prod.outlook.com>
References: <20261217035138.1031171-1-ruijing.dong@amd.com>
 <20261217035138.1031171-3-ruijing.dong@amd.com>
 <CYXPR12MB9443F8A494E8B118D5413889805D2@CYXPR12MB9443.namprd12.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A0:EE_|PH0PR12MB7094:EE_
X-MS-Office365-Filtering-Correlation-Id: 4d955edf-5b1a-43c1-3a74-08df5ca3bbac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|23010399003|36860700016|1800799024|11063799006|5023799004|4143699003|56012099006|261009223027099003|6133799003|22082099003|18002099003|261022105027099003|261021121427099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: H8RJy+dsBluaLfCtWRql8yIa6PG082duKsT7LyncLKgVBE3rM1dnuAtmAQyVRgE+4tJHw97hlEFTyr5HkmrCEFlnVLdrSwLi047u2Z32jmkrQ5cdp/+m57Jlu984UO0vC7MJfO1sA+drxPCAZtHkzQIYjVxC49dgUZpzETZ/0onhS1nBRUNvyNYPCxm/dyCeVee/XQIUC7v6RfcVDu0vB3EjbRW7HokD43nzAyxYuXeM9bFV1N3INrOYu2PfmUu+xqvVDeGsZNLPpomQsu4stWLP97C4+CvMwT74VDLKCKkJ6qEXsEzQhLBCZ110frNFB1JV6LMJAPQUAlC/hxC3xkGmAdribQJ1L7sGUDTgAxNqVWHi3gS3wXHaUHgNMYeyhEHbbn+KRB0aUjZ6yjAfERyn/yr4CpxUmjkmuVzfF65QKHTIniNd9qPYu5Vsmzmt+jaKBAIPliR64xsNSRlM9ZHBJKbXumDivDsa+FYYB18Heq1Nrc4Qa4Gu7re3ouoQf4qbidWRpc/+Hi3qQQoWUnCWTWww0jtaki0xMkk0oXU1zc9ysVOGNeAaeR65cZ4nUTD1TVqmt4qQmv/cCRo467WdHJaEa+I+c9U1L5m/BxaKBj6SQyWH7+qNymEbk01psalVY2qGfuK1aIXKD46y0wZwu7ZH2ftvxpKIMab55fMgOHwhMwC445w0L4/CI+vH2ZAqIXPBTK8/rVvQGeSHMA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(23010399003)(36860700016)(1800799024)(11063799006)(5023799004)(4143699003)(56012099006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261022105027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Eefc6FKWcW+QI9Kt+4cmTpRpkxrhFK9k4tmu9iwzZ2bsQ78e02fwbY1VBLb7XwaoF+Ii6fCXpoq2hToLrfOYKhzqM0QmFiPa2VwtHPc/rpWMrI3eD2kFiIJ2Md3g2o2fwVUgHCjKgo2+DBIlHuXUlFCeTTnqkRHvBlBajTgswBenfF/QiW8WxFu9jToFOtVbMm65r/tENvQ49fiVbKeoicEwE9mgSkqJv4m6x8CdX3rXvTpHSckGEx5t6ztfJOs3FQbQLeG62XMbk9HQJuWmTdktsCEp7i8BK+uD41YtM2PMyJQY2xr7GqldMJ0OuHgWq3XFZ3YrE86UJIolkC0po10LV3EhMfOjg/GWAExt57fluA5svfdUwv+HVIxLCFnEItQii0Q/l5af5ytF2N/GTitzLnZxje1zEkVqoVnRAEb713ua2ABXSPGF+do+G2HL
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 01:10:40.7516 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4d955edf-5b1a-43c1-3a74-08df5ca3bbac
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF000000A0.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB7094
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pratik,

Thanks for the review. Answers inline.

On 2026-12-17 09:22, Vishwakarma, Pratik wrote:
> > +	} else if (DEVICE_ATTR_IS(pp_dpm_nveclk1) ||
> > +		   DEVICE_ATTR_IS(pp_dpm_nveclk2) ||
> > +		   DEVICE_ATTR_IS(pp_dpm_nveclk3)) {
> > +		if (mp1_ver != IP_VERSION(15, 0, 3) &&
> > +		    mp1_ver != IP_VERSION(15, 0, 5))
> Positive checks with single inversion like above cases please

Will change in v14.

> > +	scoped_guard(mutex, &smu->nve_slices.lock)
> > +		smu->nve_slices.on = 0;
> nve_slices.on = 0 should already be handled by memset in sw_init. Are you seeing this differently in any case?

No. After probe, hw_init runs again without sw_init only in smu_reset()
and in the SR-IOV VF reset. NVE is not used on a VF, and smu_reset() runs
hw_fini first, which turns the slices off, so on is already 0. Will drop
it in v14.

> > +	scoped_guard(mutex, &nve->lock) {
> > +		if (nve->on) {
> > +			dev_warn(adev->dev, "NVE slices 0x%x on at hw_fini\n",
> > +				 nve->on);
> > +			smu_set_nve_slices_internal(smu, nve->on, false, false);
> > +		}
> > +		adev->pm.dpm_enabled = false;
> Why should dpm_enabled depend on nve->lock? What happens for cases
> without any NVE block?

dpm_enabled does not depend on the lock: the block always runs, the mutex
is initialized for every SMU in smu_sw_init(), and without NVE nve->on is
0, so the block only clears dpm_enabled, as before.
It was moved under the lock in v13 for a Sashiko report: a clock level
write that starts just before a GPU reset waits for the lock, and then
sends soft min/max messages while smu_suspend() cleans up. I agree that
case is not practical: the write sends nothing for a slice that is off,
so both slice turn-offs must also fail, first in the NVE block suspend
and then in smu_suspend().
Will move dpm_enabled back to its original place in v14, and drop the
two dpm_enabled checks that v13 added under the lock.

> > +			/* Not on S0ix: the NVE block keeps its slice mask over S0ix. */
> > +			if (!adev->in_s0ix)
> > +				smu_set_nve_slices_internal(smu, nve->on,
> > +							    false, false);
> > +		}
> > +		adev->pm.dpm_enabled = false;
> Same as above for dpm_enabled

Same.

> > +	if (!adev->in_s0ix) {
> > +		scoped_guard(mutex, &smu->nve_slices.lock)
> > +			smu->nve_slices.on = 0;
> Just for my understanding, is the !s0ix check for covering reset path?
> What should be the value for S4 state transition?

It covers every resume except S0ix: S3, S4, runtime PM and GPU reset.
The slices are off at that point, so the mask goes to 0, and the NVE
block turns its slices on again in its own resume. For S4 the mask is 0
after thaw and after restore. On S0ix smu_suspend() does not turn the
slices off, so the mask stays.

> > +{
> > +	const struct pptable_funcs *funcs = smu->ppt_funcs;
> > +	uint32_t lowest;
> > +	int ret;
> > +
> > +	lockdep_assert_held(&smu->nve_slices.lock);
> Capture this requirement in function declaration please

Will do: the three helpers in amdgpu_smu.c that need the lock get
"Caller holds nve_slices.lock." in their comments, and
smu_nve_apply_soft_freq() also gets lockdep_assert_held().

> > +		return smu_nve_set_soft_freq(smu, slice, nve->soft_min_mhz[slice],
> > +					     nve->soft_max_mhz[slice]);
> > +
> > +	return smu_nve_set_soft_freq(smu, slice, table->dpm_levels[0].value,
> > +				     table->dpm_levels[table->count - 1].value);
> nve_slices.lock is not held here.Better to capture requirement in function declaration

It is held: all three callers take it before they call this function
(the clock level write, the limit reset and the slice turn-on). The
comment and lockdep_assert_held() from above will make this visible.

> > +
> > +	if (!smu->ppt_funcs || !smu->ppt_funcs->set_nve_soft_min ||
> > +	    !smu->ppt_funcs->set_nve_soft_max)
> > +		return -EOPNOTSUPP;
> > +
> > +	guard(mutex)(&nve->lock);
> Which values does nve->lock guard? Would it be better to take this lock
> only in smu_v15_0.c nve calls?

What it guards: all fields of struct smu_nve_slices (slice mask, clock
table, start clocks and user limits). It also keeps each group of NVE
messages together, for example soft min, max, min.

Why it is needed: two kinds of code change this data. Sysfs writes and
the NVE block hold pm.mutex. GPU reset, suspend and resume do not. For
example, during a GPU reset smu_resume() rebuilds the NVE clock table.
If a clock level write runs at the same time, it can read a half-built
table and send 0 MHz to PMFW. The lock makes the write wait until the
table is complete. Sashiko reported this in v9 and v10.

Why not pm.mutex: pm.mutex is already held when smu_reset() calls
hw_fini and hw_init, so taking it there again would deadlock.

Why not in smu_v15_0.c: those functions send one message each. The lock
must cover the whole step: check the slice, read the table, send the
messages and update the cache.

Reset and S4: the lock order is always pm.mutex, then this lock, then
the SMU message lock, and nothing under this lock waits for a reset.
So reset and S4 cannot deadlock on it.

> > +	min_mhz = dpm_table->dpm_levels[min_level].value;
> > +	max_mhz = dpm_table->dpm_levels[max_level].value;
> > +
> > +	if (nve->on & BIT(slice)) {
> > +		ret = smu_nve_set_soft_freq(smu, slice, min_mhz, max_mhz);
> you can send nve->soft_min_mhz[slice], nve->soft_max_mhz[slice] to
> smu_nve_set_soft_freq and move the lock inside smu file

The write keeps the old limits in the cache until PMFW accepts the new
ones, so a failure can send the old limits again. The lock has to cover
the slice check, the messages and the cache update together.

> > +		if (!nve->soft_max_mhz[i])
> > +			continue;
> > +		nve->soft_min_mhz[i] = 0;
> > +		nve->soft_max_mhz[i] = 0;
> > +		if (smu->adev->pm.dpm_enabled && (nve->on & BIT(i)) &&
> > +		    smu_nve_apply_soft_freq(smu, i))
> Same here. You can take the lock inside smu_nve_apply_soft_freq. That
> should simplify your locking and make it easier to scale for future IPs

smu_nve_apply_soft_freq() also runs inside the slice turn-on, which holds
the lock for the whole sequence, so it cannot take it again. A new SMU
needs no new lock: it adds the three hooks, and fills its NVE table under
nve_slices.lock, as smu_v15_0_init_nve_slices() does.

> > +	if (clk_type >= SMU_NVECLK1 && clk_type <= SMU_NVECLK3) {
> > +		guard(mutex)(&smu->nve_slices.lock);
> > +		return smu->ppt_funcs->emit_clk_levels(smu, clk_type, buf, offset);
> This is just a write to sysfs. Why is lock required here? Even if we
> print some older values, it should be fine.

Agreed. Will drop it in v14.

> > +	dev_dbg(smu->adev->dev, "TurnOnNve slices 0x%x PMFW clocks %u/%u/%u MHz\n",
> > +		mask, arg[0], arg[1], arg[2]);
> > +	return smu_cmn_send_smc_msg_with_params(smu, SMU_MSG_TurnOnNve, arg,
> /nit/SMU_MSG_TurnOnNve is just defined with __SMU_DUMMY_MAP(TurnOnNve),
> it gets plumbed to PP layer in later patch. Suggest to re-order this
> patch after it is plumbed to PPSMC layer

Nothing sends these messages before the next patch sets the
dpm_set_nve_slices hook, so each patch builds and works on its own.

Thanks,
Ruijing
