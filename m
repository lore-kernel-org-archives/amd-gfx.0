Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 392C5606A31D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 01:35:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=D8vEnhpI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C2F2210F0C0;
	Fri, 18 Dec 2026 01:35:25 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011057.outbound.protection.outlook.com [40.107.208.57])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 576B910F066
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 01:35:19 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QgI6epaD/zaK3jfRSc3M/og4tg+NUENQYAwRk9BoVDyj/YynDvDANH0AE3SLCYnzACHJAQI6i6VtdX7rtcO0rcznoEVSouKDLvVbLOc1oeEbrzXzsO/AjAOZ2pPbBBDMCEue0jqayMCAmMYn7LaZ2SH6IVMh8ZHvSKEB7k5v1m7+dNx+1/LDEVzUHRolDvmSJGkmXcIe7WKQHL+NxaGtr/D25XvmSgJmNJc5o/IB2l3lOsN/2Ppck5u95YZmaguVJw2Y6caRnicv+5iyrzqWsw1+ofWNOvDs9ERqa50CyyPdnk7zOuPOiKDOP+5mUdpAmPJ7iVjPfkmKjve73vArdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dmCiieORgE3MXHbYQ7pmBvEwrNM5HfLEHl07tiFDTMs=;
 b=Wq7zY+ixiJktxyG8jXHD8jyx5C7XaVEYzkIRGiST0BkRhzxH7FTlzUTNZ/A8nzRSrAyi6JLwT+4bjJxDOcUrxsIVyPhzG38KGBVCQOxc1K0cS6uEjgZb1xYO9NomLis+JJZH0Fr1mSiv5zL+iN+UkI4jawFkEkFC11TMMfLmgyYX53jiQK4K2eaYp6QS406IfARJvp9DYp0CXkpH9Pq61h1M5Oxd68+NF+o4X7SQPhJYc6MMjhNYmvULyccP40Z9RD4gufXd98fRE9gj+ZJ9cNWycskacQH/VVzhHenLjqrxh7FTLDWUxyyA18OsZ9LV8CRpYfj29uq8NcQqlaMbEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dmCiieORgE3MXHbYQ7pmBvEwrNM5HfLEHl07tiFDTMs=;
 b=D8vEnhpIWngG7am7mIQW00izGKsG61sFxHexxFQHS6F2DRkVDAXF6mVDK4SeUG5OxOH2syZfig0/5JgwVr09LV1A2IxMYvBYrPQrQQsRuFQvh+1I0okiSb6C2ljA90CnNIDL+gAZWE5CNAcKwrGPbt6EoP0hXaU2SAnrp87JJas=
Received: from PH0PR07CA0103.namprd07.prod.outlook.com (2603:10b6:510:4::18)
 by DS7PR12MB5960.namprd12.prod.outlook.com (2603:10b6:8:7f::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 01:03:24 +0000
Received: from CY7PEPF000000EA.namprd04.prod.outlook.com
 (2603:10b6:510:4:cafe::61) by PH0PR07CA0103.outlook.office365.com
 (2603:10b6:510:4::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 01:03:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CY7PEPF000000EA.mail.protection.outlook.com (10.167.247.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 01:03:23 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 19:03:23 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: "Vishwakarma, Pratik" <Pratik.Vishwakarma@amd.com>
CC: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>, "Koenig, 
 Christian" <Christian.Koenig@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Liu, Leo" <Leo.Liu@amd.com>, "Zhang, Boyuan"
 <Boyuan.Zhang@amd.com>, "Wu, David" <David.Wu3@amd.com>, "Cheng, Benjamin"
 <Benjamin.Cheng@amd.com>, "Yao, Yinjie" <Yinjie.Yao@amd.com>, "Guttula,
 Suresh" <Suresh.Guttula@amd.com>, "Lazar, Lijo" <Lijo.Lazar@amd.com>
Subject: Re: [PATCH v13 02/10] drm/amd/pm: add NVE slice power control
Date: Thu, 17 Dec 2026 20:02:47 -0500
Message-ID: <20261218010257.2645164-1-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <CYXPR12MB9443F8A494E8B118D5413889805D2@CYXPR12MB9443.namprd12.prod.outlook.com>
References: <20261217035138.1031171-1-ruijing.dong@amd.com>
 <20261217035138.1031171-3-ruijing.dong@amd.com>
 <CYXPR12MB9443F8A494E8B118D5413889805D2@CYXPR12MB9443.namprd12.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000EA:EE_|DS7PR12MB5960:EE_
X-MS-Office365-Filtering-Correlation-Id: 6115199a-2e8a-40c0-8b47-08df5ca2b75b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|82310400026|36860700016|1800799024|56012099006|4143699003|11063799006|5023799004|6133799003|18002099003|22082099003|261022105027099003|261021121427099003|261026121527099003|261102123227099003|261028144727099003|261009223027099003|261022075727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 2y9Bkdhj9SwdvOhfs4yhLaXklc8E8p2gDGZJGttHXdOOnuSRHiv7UT5qPlHuuNzV6/SzrZokyNX88k5v1hf3z3ijYsKPJQd6980I973kAMhrzcDB2aBdOXjEHRiPhLwt12nHCIhuAYNBDX9bFrulwkO9rx8fD7WsBTjBdIReY3qmb02R18xjCWlirwx15+H8m9ONvrlkmKimGC0XQCmoHN0aMfo3tIvWszuDPdxODC8QD5NNkm9sAxHgKbnUNr+hEkzdDBLyr0uzjEAfp8XgzP2COgygspC2kVbGrJ1xvVvdhpArk5XSUV5c98Cz5rKJhSuS+0vrT/5ufhXuXnMiXKMDtBCWAYsHrvl+hKMIPLI0TSOa+ez6t8dvRzaZPHJOgG0Q32E3zHZNavtPiFBpfRZutmDTCQ+vo6UK9gIvFdooVjXHAJMaM3pDAdj7n2et1BjuW+ldw9iNinA98pwu+4Crt8QUkTqismMA1KaND/qcE2CH6hE2vpeezXrw17v4Yb+O9xGe6KgC75cmo1toAmovHsTfg7KXtdVEofMFnqnPpXb1R2xZnQremBNfTly3T/dugVshdDQ6Vn8Sln4mMA4mKmQmkEDKH3uBHbPVNOZWYhCsOMPxAkRFE1y+RJDzjIVPt+zD3SynTTSVARwCN/QFX1gmTfLl9BngV09V2aMQTq6dOCYLf6a5bZSF7KwIlZNXL0BwnQkONRLmGvJEfA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(82310400026)(36860700016)(1800799024)(56012099006)(4143699003)(11063799006)(5023799004)(6133799003)(18002099003)(22082099003)(261022105027099003)(261021121427099003)(261026121527099003)(261102123227099003)(261028144727099003)(261009223027099003)(261022075727099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: V11Fane3AnP4AmUoNlBRb5B11iAZji37yo6qgLx9v+OKhky+rquaq/wZ3ofJQxXXYWGNXpLgsvijbJ17rSZTZjKJQ61ACyvex2tLS5GXCZWJXFmW6/jVOl/q/dcitIkh3+0/SPsYdY23IO2rO0xyCgULLiKOXq2upJtEa4H1PNZ1FntTcJyXX3FAqgUHGmGleEke9oGOnPL7SUJThHecOabQAnQK9ADr4GXv91cXiSe+mFishEzkymdFV3KK98hfGUcSp6+2rnFYTItk5i4UvdYNYrP12D+104r6WO4nwoS+7aMtp3/4DGj16TLpB6O8/LNbwHFpSu/wLI4AUXrBI63aa2sxmUwptxFZRnUlm67ZsbX7EX3Xym0e9/MQJ1YD6rIlr5GH9O+dSfjNDqhEjlQ0WEvBc4m7tUQABd5xywa1nudhPWcAcuftCBHsWNtJ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 01:03:23.9734 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6115199a-2e8a-40c0-8b47-08df5ca2b75b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY7PEPF000000EA.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5960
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
