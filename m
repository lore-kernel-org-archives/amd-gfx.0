Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A24606A32E
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 17:05:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=WzrHhU2U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0003C1138F8;
	Fri, 18 Dec 2026 17:05:08 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010034.outbound.protection.outlook.com [52.101.201.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A01211390A
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 17:05:02 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hXFrRiIkhyPD+XbYutCv1+NY+RaLJKRVtQVSepdyP5iR0/scGqZShRtrrGpq5oOF6M3E9jJ6IMRXxs/kjwURCFY+7seNWbZm6+sSiaND6cst3Ch+pnQa8t1QNLPFacRcQVVA95U9X4mwlhAPDmwcU7lO/+FCWmBJ20bjrzkHP1gmxvgBsThr/r3LBgDLAoTTI2PMEM44xjgtfm7kk5b5sMK+EmW5b7dF5ToDIv65jdRdSmeFY4eyTEXqU7pjZiHb7wWu4WDdlcUjEJlkpLw2HNMpzRQpDvFrrmI++qB4ibwQFF1jL5fZUWojCv1STen6JpoiLI01vXAGGDYPlM2DeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s3FmQpCLS6jcTT8Bi30zY6cyzD+6uM2qPYTme36lfyc=;
 b=pW4jnfearY9lPVrfstrfYMAmYBRvcLw8I33YdXhfv/py+QROY0bpJ8KJ1YTL5bWUxBjCNDpPsWIRTyMUJqhYqA+5w/k4T3O86K1FVXNzOZVniDZFv8nw8FM/fN6F5lIB3g8HAQgFgRfj+Td+ryxamYp/cwXHf3riQE5e3Wl8lLDNBVdYC47KaAjohhfka8xFst/ROYP2m7Bhv/cG9bou9nYh53PEF3d3bG5j92FDtPHWoA5LogM+vGK0apVW0hrmyq/Uz+G2SKGvXkCbq9a5o3qJrXBGLgubZeKgAYvIToquGGtW+Ijhye+Pe7MZ7x6Z1ECOfegFkNxy4GcJpRxMZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s3FmQpCLS6jcTT8Bi30zY6cyzD+6uM2qPYTme36lfyc=;
 b=WzrHhU2U9vNRuDKksi3PSwDjQ5e6AWe1qAjM1R+qEmjcXcl1gQPNd9YQpy1m2gZz5/ci/OLZg4GpMVrFc2sywAQGCk5SRu3SlJzugBti9n6d8I1G6RcYw+9J1QvN1z03d12JhxbUFoVWliNMDRqqlMrysRb5fMxlEWLhL6dqOk8=
Received: from PH7P221CA0027.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:32a::24)
 by PH7PR12MB6908.namprd12.prod.outlook.com (2603:10b6:510:1ba::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 17:04:57 +0000
Received: from CO1PEPF00018863.namprd03.prod.outlook.com
 (2603:10b6:510:32a:cafe::39) by PH7P221CA0027.outlook.office365.com
 (2603:10b6:510:32a::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 17:04:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CO1PEPF00018863.mail.protection.outlook.com (10.167.249.148) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 17:04:56 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 11:04:56 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <Lijo.Lazar@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, <Christian.Koenig@amd.com>,
 <Alexander.Deucher@amd.com>, <Leo.Liu@amd.com>, <Boyuan.Zhang@amd.com>,
 <David.Wu3@amd.com>, <Benjamin.Cheng@amd.com>, <Yinjie.Yao@amd.com>,
 <Pratik.Vishwakarma@amd.com>, <Suresh.Guttula@amd.com>
Subject: Re: [PATCH v15 1/9] drm/amd/pm: add NVE slice power control
Date: Fri, 18 Dec 2026 12:04:44 -0500
Message-ID: <20261218170444.3747584-1-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <9c9a182a-4d93-4221-acb7-a93c1fbc205a@amd.com>
References: <20261218051609.2976483-1-ruijing.dong@amd.com>
 <20261218051609.2976483-2-ruijing.dong@amd.com>
 <9c9a182a-4d93-4221-acb7-a93c1fbc205a@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF00018863:EE_|PH7PR12MB6908:EE_
X-MS-Office365-Filtering-Correlation-Id: b117f13a-dc11-457f-303a-08df5d290b17
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|23010399003|36860700016|1800799024|56012099006|4143699003|11063799006|261009223027099003|6133799003|18002099003|22082099003|261026121527099003|261022105027099003|261026140227099003|261021121427099003|261028144727099003|261022113327099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: wbf84nXd8GIvdBcpkzrgiJX+W6iqjWEIs9T0tzq4EYXnTZ2IA5bog/huGktuEdZa3NpiK+BUOwxzPzhDQMT9UIDJ1EoEyeB3UEh84sOCKpdjKGp+dYq1duzyde3xz0elsWxt2BtTf+STgOYrK4SpqSNIYkuB8vrdaVtBJ7C3txss0AiKPgH2y74R7L6L7sazfe+fo2Q/chJv5ZKqQ3KognGFOksMhR2ClmjuBE05FxEsrtYJz7Iwdw2xzsgPDiMlXpOcO70bCqKOIAmDaQgZdH9+t15tnaSlNjsi3j/Xtf31M9dH+4dGA2KVBNlmhom0SmGph+vBYU5L2sij+0ghhX1+FJJEen1owAfWp799CcyQU3cxH3NgKBscnygUkAqaMzP/ksDsqzOZ9fToZ2mOA9dx9Sw5qAOwOYOblYclLvLEf3RB+gwWPVkoUPjJUIEWnj0OG3cP79Xmy/5w6pVmW1TWKIWb8iFEvt+VSxuomFmX62zGr2dFFNYwvQ3KOQxFqI0LhvrFPkbEvJDYMY4dsb9fgy1DYuwo1XQcUAHo0+efc+CQwJH1nXF0cCIHo9L4OihvdrXCimXUaMpwFBh0xAb0fcr1h+QvQlXpda5HWkhHgX5KpIYn2sFPFFHt85OjyaR+nOKzpREmNsaP14t0GfjqKLATmT49hcf3YbBIoTJsIxIyxJZZMa+beJ+g8DGX7s8JgRdS85VztvmX0virjw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(23010399003)(36860700016)(1800799024)(56012099006)(4143699003)(11063799006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261026121527099003)(261022105027099003)(261026140227099003)(261021121427099003)(261028144727099003)(261022113327099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: qY+V0KS45P1eNddYmigKpRq0tCVAQ2jqEKmygP2p2R+ijgO+wfGv2VIqTbELTqqrS88x94JnkuEgepJBcOVpz5QZv3jTWP0qKXawkk2AzzYNtdNikfYml2am6RrG7hLoGrWS0sGryAzeF0X1Iqinotn7mbM+MRElY/15Pmr/EHUv08lTgoV1eoMBw41aLouSXbq6kD8d68ALFKFXjkakbproTr+IOiplrrXQle1JXAfHE8zh1j0H04u1xRnU9yOKoQR8v53R+v6rqOLv5K7OzSwHhcrK1d1313B3Hh+0l2+ceL4olUA/+Qsqv2vHQrkiNxH8oE5DY608Yq96iQ63TIv2bBQlqajE050suF7kHmkEF8d1ZLJj1GjLWxixVyU74jf88T4/Zvj/OnMwK6lXIA4lKSMcD1KwAwBCdCzNVpa8uwSwLmKOGB9TdNOnUvMU
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:04:56.9932 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b117f13a-dc11-457f-303a-08df5d290b17
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CO1PEPF00018863.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6908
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lijo,

Thanks for the review. Answers inline. v16 will have these changes.

On 2026-12-18 06:27, Lazar, Lijo wrote:
> There are too many things in a single patch. Could you split this
> smaller patchs - ex: sysfs additions, generic smu functions and smu15
> specific ones?

Will do. v16 splits it into three patches:
- swsmu: the NVE slice control and amdgpu_dpm_set_nve_slices()
- SMU 15.0: the NVE clock tables, the slice turn-on/off and the clock
  limits
- the pp_dpm_nveclk1..3 files
The SMU 15.0.5 patch stays after them.

> > +	AMDGPU_DEVICE_ATTR_RW(pp_dpm_nveclk3,			ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
> > +			      .attr_update = pp_dpm_clk_default_attr_update),
>
> FYI - recently, we found a bug related to this static array, now this
> has been changed.

Thanks. I see your "drm/amd/pm: Use attribute group for pm sysfs"
series. It is not in amd-staging-drm-next yet, so v16 keeps the
current attribute array. After your series is merged, I will change
the nveclk files to follow it.

> > +#define SMU_NVE_NUM_SLICES	3
>
> Do you mean a MAX here?

Yes, it is the array size. Will rename it to SMU_NVE_MAX_SLICES.

> If you foresee these slices varying across programs, you may keep a
> variable for the number of slices.

Today all SMU versions with NVE have the same three slices (base,
encode and decode), but a later SMU can have fewer. In v16 the SMU code
sets a variable at init: the mask of the slices that it has. The common
code uses only those slices. The mask does not change after init.

> > +	struct smu_nve_slices		nve_slices;
>
> As this looks specific to smu15, you may keep this in
> smu_15_0_dpm_context

Most of it is SMU 15.0 data: the PMFW clock index of each slice, the
clock tables, the start clocks and the user clock limits. In v16 these
move to smu_15_0_dpm_context. SMU 15.0.5 does not allocate
smu_15_0_dpm_context today, so it will allocate it for this data.

A small part stays common, in smu_context: the lock, the mask of the
slices that are on, the mask of the slices that the SMU has, and the
callbacks (see below). The common code needs this part: the NVE block
calls amdgpu_dpm_set_nve_slices(), which does not know the SMU version,
and hw_fini, suspend and resume use the mask of the slices that are on.
If you prefer, this part can be a pointer in smu_dpm_context that the
SMU code allocates, as dpm_policies is.

> We have too many ppt_funcs now. Instead of keeping everything inside
> this big one, we don't want to add new ones if functionality can be
> contained is specific controls.
>
> For ex: you already have standalone entity to manage nve slices, it's
> better to keep these as callback functions that can be plugged into the
> same. You may add specific callbacks to fetch the number of slices also
> if that is not going to be the same across programs.

Sure. In v16 the SMU specific parts become callback functions in the
NVE slice structure, and I will add more callbacks there when they are
necessary. v16 adds no ppt_funcs, and the three ppt_funcs of v15 go
away.

The number of slices does not change after init, so a callback for it
is not necessary. The SMU code sets the slice mask at init.

The lock rules do not change from v15.

> > +		nve->start_mhz[i] = clk[s][lvl[s] - 1];
>
> Do you need to keep this separately or is this just the value at 0th
> slot for each slice?

No, it is the highest clock of the slice, and TurnOnNve uses it as
the start clock. It is kept separately because the level table can be
empty, for example when NVE DPM is off. TurnOnNve still needs a clock
then.

Thanks,
Ruijing
