Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1230606A32F
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 23:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WVBJMHK2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7CC6910F73A;
	Mon,  7 Dec 2026 23:54:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 59F6510EAB3;
 Mon,  7 Dec 2026 23:54:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796687668; x=1828223668;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=1wuvxJmQI6IKmc7xBQ2O9Eb0yu7URfOQ2pEfbKbKPPI=;
 b=WVBJMHK2SMHjtS/lQsI9zyDUKyP1vHtpD32m7C5wLkz4+CVo7si0shvg
 pEmZOPt93ziwDaJpqUmWW2IeXocxWSL+Tam5NoDp9JushzrU8X7MKenOw
 7/UOVt1ukURUqFG2bxpeyy5nqBL0Jwuvg6q84GWrJhLMJcshYKO5NiAU1
 qrntzgbHtyhk3nUZbF/Rp1GmhaRzaG+CEPLMwDwncOizJiUCWU72QTfNh
 Iao1dTs7fB41klHKhpZMoGsyP7CGaGnMWbXfPXhnztNhr2gMbBK7dV3kt
 PaowQJ8wSCel66oXWxjcti2zxDoXP4t9RX35W4hEoAUy2REWEo8i15NCT g==;
X-CSE-ConnectionGUID: 0USHaAeiQAGmCEw9jB/ESg==
X-CSE-MsgGUID: 1drnY7LpSqGnwwuIH94Ttg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5523148"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5523148"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 15:54:28 -0800
X-CSE-ConnectionGUID: x4O98ydlQCGqdste5q+sAA==
X-CSE-MsgGUID: Z7znYN9QReW7V636NdK48w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15107206"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 15:54:27 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 15:54:27 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 15:54:27 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.7) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 15:54:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o0a566DKP3EHsZ8ioClxYt+6zacX++zZXqVM2xDE5gXojxPDiFgMQPondxjzU0M1rd1q0kOt/nw0qjBrPCePHwUYwgjV6MA2xWBiN8lgRCZDtW1SKvYepz0H+3QEo2sCdVq+fmziofsErIwRUdmVYrhVnb1Sr1mgQu3qzMRVLEZPVIiBfGU0+A/PyGgPPBbNWjT0vhDtuAaU++Q05KyfGxxvta178ZP9wJLP7ck8lrrEZER1QuGDHbJtme1lcU6bXh/3nDeKxttdI6bUkb2J+22YtIJBPSgrB5hwfTIRKYTv8WD3hnsKIGEevqQoVQ4fvXrt2f2g/ounru5l4gmDuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8YEI9uAezOjsNPIhV2HL+en1vr2Gj2PdKMZSQbuJxMk=;
 b=PO5U9RQv14DLgGMknZL1AtnijMOa9rwRVT+tH+fDhiRrMlhqY5Kj4jQzAw/uBzmfKkC22To52q6uP5OfHRkbVgJVoLpNSsiVlaEXEtEgOXgzO65sQcEb0Mn+1SLl99RBBX55liIv15YIOD5blq4w10nrdBYluG/LGgwJIcgmwcKuGNqXdYd8M7sXW0jmo/ARK0Rh+M3dVvkXQiZRxrt7qAVFIt9be1TVWIM0rChkgCt9fJGxTs3GYHSQNI8g5YcXWMep+VOiwkTFXCXTZv6jDyMyOJDVCBnTw6DSPTRP/HOb4IfeYJrF0/7o5UU1T3a13gNzHeitGIZULvbRZcnaPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by FT1PR11MB981990.namprd11.prod.outlook.com (2603:10b6:170:36::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 23:54:24 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Mon, 7 Dec 2026
 23:54:24 +0000
Date: Mon, 7 Dec 2026 15:54:21 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>
CC: Rogerio Lucas <rogeriolucas@gmail.com>, Natalie Vock
 <nat@pixelcluster.dev>, Arun Pravin <arunpravin.paneerselvam@amd.com>, "Huang
 Rui" <ray.huang@amd.com>, Matthew Auld <matthew.auld@intel.com>, Thomas
 =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>, Alex Deucher
 <alexander.deucher@amd.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, <dri-devel@lists.freedesktop.org>,
 <amd-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 <regressions@lists.linux.dev>, <stable@vger.kernel.org>
Subject: Re: [PATCH] Revert "drm/ttm/pool: Try harder for beneficial orders"
Message-ID: <axdHLT36cCyl7AND@gsse-cloud1.jf.intel.com>
References: <20261205024457.1581691-1-rogeriolucas@gmail.com>
 <20261205024457.1581691-2-rogeriolucas@gmail.com>
 <c07206c0-bf5c-459a-b4e1-529dc9ca1cf2@amd.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <c07206c0-bf5c-459a-b4e1-529dc9ca1cf2@amd.com>
X-ClientProxiedBy: MW4PR03CA0114.namprd03.prod.outlook.com
 (2603:10b6:303:b7::29) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|FT1PR11MB981990:EE_
X-MS-Office365-Filtering-Correlation-Id: 75fddbb9-2bbd-4809-1b6a-08df54bd6b6f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|7416014|376014|1800799024|11063799006|4143699003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|261009223327099003|261021121427099003|261021123027099003|18002099003|22082099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: Pr5/gKtgNw7acJb7kEYZGN5p8Untx4LnfnShwbGYcDu/uuWcyNvPVNObexCaYqJbFNrbzv7hBJJL0/Tz8WyHICRHRwMGIW7e+SHPHf6+n2ZKiatIvPQ9i1BFmGcaU/N2b8NFlWnNTrwYGJxpxyKQrX99CbaMxh9iG5hVKUxhogxFZBZiquQYcbqEhvUSCKXwRy45smUJJPAfGxP15/MT29G02JxNJfwixMI3lV4ZO6NrNkNtjINokWJ1o3vtBeFoaiQt8bb84aLXcGBVvsf04Hbq1f1gVEAb511UYCn3XQh27wLdPYu6cNQfuclQ5rbVJaph0E+YvbYysIdobwvtHfbF5Wy0bCrpjxqfI9t4S3WK52pqO9DGobv44Zlk1PrnpupH48/Pj5+38JHqgszUi3dCWgzCqIOzj32NmnvSBJteaodVqwJyShpirDg/DIenAQZlO5m+tOnDe3ZTIukXcAl/chwGz0q//gaw5lDkvt3ZowH55kD9CLgO655PzCkJ+A/nkqPEVfFkMh6uH4yX5WhoMMfcGZeyPUDG7a7kSjkiOtaODEo57pWqEvPyXJjL99SOsN7owA18Ubwa8OV+bnUzrWQpeUhPUyudgIuvOVijX6vNqfpduf9I5t6bAlrN
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(11063799006)(4143699003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(261009223327099003)(261021121427099003)(261021123027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?fIkUg0I8sWp7tNUPmfuwjDVWsJ/Qf+JUWR9aQThpHsBc0XfYOANuYdr1TZ?=
 =?iso-8859-1?Q?LRNI5DfZGBk19WrYsLjmzm6HANT/JSgEiE3yaToE6BsZ2FM+YE4aEFGonL?=
 =?iso-8859-1?Q?VBXPhkqHJ9TWVrUrLs88KvZtTwnCXhe8LdWNCVr/6FJ739Nf7vhSm1SeMk?=
 =?iso-8859-1?Q?OE1J3N/5o3plhPHppOXW7/yf+uouwoJu2c+vBET0Bix8V+XcbZA8aRz1Wg?=
 =?iso-8859-1?Q?yIWj8fKEW1xH5t/MNtzqWaXKRQO1Umr8IcFxlsO64KyxBu+DZivQ4UT3wl?=
 =?iso-8859-1?Q?EFEAqAXpObKTQ5ID5CzSWSyuBfgsbpk5H8zlwkHMTLfmwO0oSbbWp93zuu?=
 =?iso-8859-1?Q?FAkA+uUYF6cUrK89GoxVhaDc29SKdbRVyF6e3j1pPRkD/3Zm/GAEwhOlCT?=
 =?iso-8859-1?Q?bL4JIgNByVPvEcBaNxVfXS5NZ1mYA8F3uPs5t4kTAJkZ8SBYffzy1jh85u?=
 =?iso-8859-1?Q?o42JwdRVf/OrktxKtxub2Z9YcKB+1BYdyUUQpr9JF84b4jnEKCaxTKGidL?=
 =?iso-8859-1?Q?+P0H/cRamFMsNCwC1f5gROljD7qDWvqM/nwh7pwNuyiFeJSdXnnb1sbmMC?=
 =?iso-8859-1?Q?9WDERmVrG/Jv+0QmsJ4/C4WnenyNGwi6oXQgs5m1Wp8BctYOpWvhctMsAv?=
 =?iso-8859-1?Q?G74OD0Sol93IR4D0ElpY3iqBJh6lj7R83HQoRk8E7fRuwEg3ax8I398Hba?=
 =?iso-8859-1?Q?fWq1YBi4NNjEOfZb0y/X2IphXuFGUFH9P9Vvm4y2PNWh1oRXKx7gG4ulGZ?=
 =?iso-8859-1?Q?+oREDBi5zXSlhCAvsCb49mWdG3sDX8pC3t1V+I6oA+Z0aovOwaY4XG6oxb?=
 =?iso-8859-1?Q?Fvdsy4cxujihgstaK9nqf7p1UBFhuxVt3YFJMj1yWfnCQtUjlBOmJWZPo0?=
 =?iso-8859-1?Q?lEff+2MBQxNdx7A352MF8Mzh3xxkoCZel5f3tLHfpVDC1FZa1FQtTaeqfg?=
 =?iso-8859-1?Q?7xvZJZV0/gV3FLjnuzOga1Y3AVcwjnNJWV2axMQdfPYE3TdQm++B1y/4G/?=
 =?iso-8859-1?Q?Yqr8Ll/OGCER+jR2jXJDl3xeJvvwuiayRGXmEDhocm0Hv+fizvhwU998PM?=
 =?iso-8859-1?Q?NZikTCjqaAsqo1cS6/IVMxD0hFxLOJeHOgn+1L3+So+FztiAD/vdInOevN?=
 =?iso-8859-1?Q?Cofgl2C3N34XiIpnLupWidFxhIfAFZ9U/kMI61ePqaGKncvzJ5z8cu8PQ5?=
 =?iso-8859-1?Q?nJfQ451zJ5o2iXPX6L47oLS/SZ1P7QNYCyPS9cxbr1hQvhCUNIiQlZSbfK?=
 =?iso-8859-1?Q?8YC7r7/pWfKVhhzSWvezA2j5wpp0KTzhHOjiwxVeCon86jaNi8pd9t7AA+?=
 =?iso-8859-1?Q?XxzWZwruVDLBaHocaUeZA3yVpaFhCQ3Rv4vqKOwmWlEvrvquLz65E/gn5k?=
 =?iso-8859-1?Q?y8tzkw/aC9NUUvdsmX7D84qBmtniIvOklA37d0/lXH/Z5DMo5Zhc9xkbEQ?=
 =?iso-8859-1?Q?duYBFr3oE55mv4QZ1aFyGeT85tu/f2m/Wt3Ho2K/dybLUfukLjoFyMA3y+?=
 =?iso-8859-1?Q?PaxmzGimKPm2G53KYIFjOCO830lKpT973GBSFwtJcOnl9Svjxms559AUQp?=
 =?iso-8859-1?Q?/fm5XIIecUiSlc8J3EqA23v2RnFPvuRCV1Bvnk09NKilO+7XIKx8nSykl8?=
 =?iso-8859-1?Q?9FSrvcPV94X+N19LhlPhlOWotxPeng57VQr+WpGkEM7XzJUlq5l+gyRtBA?=
 =?iso-8859-1?Q?spViBITKpKbECbmZAg+IjPn7ehgNgzjf94Ei2m+PFB5bTl6oSF4te1M86z?=
 =?iso-8859-1?Q?Y7xZq0+blOXTdZLGWmA24QlMxqprveK0oqHxjIgTt5HACUejUo5NdCEtRl?=
 =?iso-8859-1?Q?BKdOaRp8SQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: ivsNhiDcMf0siV/SbBBL9Ud4HA7AlIcNttIQNgZL3xHzAmIT5DOh0zi12h8wl8JvPRyTA3ojXlZja9KZxHMlhnHJ0jYs9oMFHzc8NH8ynn8l0G0swbqrraEMI1hyP69d4f9RM9QU937Jyke1ErhLAFx/6+kgk3pbRg0Hd/hn9PYbo9iSGfxnbd3/9v57IrRWYzRHsPwPhsc1fLTLYW/P0RQEeSxXV64W7JBw6ianDJr4qKEBy4b/LqdpnKGOJQlaAvQ4Nbn4CVEBv5SrsLfuvpKow1/jm2yeanbdAuv4dE22p0OfT9zIjWmbEvDOFzXqPAYTI2MgDJsZWu//VdD6Cw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 75fddbb9-2bbd-4809-1b6a-08df54bd6b6f
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 23:54:24.2259 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dc0tEW/au/ui6dS5cr1vUEvCEidaNgaNC7MP5M9QLuw/QDSVf/tDm+6cjiPigbm5/gSVDVw/WaN5+6S0vPuMEw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR11MB981990
X-OriginatorOrg: intel.com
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 09:24:54AM +0100, Christian König wrote:
> On 12/5/26 03:44, Rogerio Lucas wrote:
> > This reverts commit dd8dde5745eaf7509d5565d539d0c0bf4148bfe7.
> > 
> > With __GFP_RETRY_MAYFAIL instead of __GFP_NORETRY, an allocation at the
> > beneficial order no longer fails fast when compaction cannot form a
> > block. It enters direct reclaim and the reclaim/compaction retry loops,
> > for every chunk of every new BO.
> > 
> > amdgpu sets the beneficial order to 2 MiB, and on APUs most BOs are
> > system memory. On a Radeon 610M with fragmented memory, the compositor
> > enters direct reclaim at order 9 from amdgpu_gem_create_ioctl(), and the
> > cursor and window switching stall. Seen on distribution kernels, with
> > kwin_wayland and plasmashell on 7.3-rc4 and with gnome-shell on 7.3.5:
> > 87 direct reclaims in 15 s, all order 9 with gfp_flags 0x386dc2, the
> > gnome-shell cgroup spending up to 514 ms of each second stalled on
> > memory with its main thread running in reclaim and compaction rather
> > than blocked.
> > 
> > With one page pinned per pageblock on 7.3-rc6, 64 order-9 allocations
> > with the TTM flags took 12 ms at the median and up to 321 ms with this
> > commit, against 0.1 ms without it. Each run reclaimed about 280 MiB
> > directly, pushed about 0.4 GiB to swap, and the retries got one 2 MiB
> > page in 128 attempts.
> 
> Clear NAK from my side. This is perfectly intended behavior for amdgpu.
> 

I will say we have seen this on some Googlebook products based on Intel
devices, which is the entire motivation behind this large TTM/Xe series
[1]. This series should provide all the necessary TTM hooks for AMDGPU
to implement a defragmenter similar to Xe's, which I highly recommend.
Doing so allows reclaim to be moved entirely out of the foreground path
(i.e., page flips will not be missed due to reclaim activity). In the
background, memory that is not ideally placed can then be iteratively
shuffled around, with reclaim entered in a way that avoids impacting
page-flip deadlines.

With that, I don't think a revert here is the right solution.

Matt

[1] https://patchwork.freedesktop.org/series/180217/ 

> Regards,
> Christian.
> 
> > 
> > Fixes: dd8dde5745ea ("drm/ttm/pool: Try harder for beneficial orders")
> > Cc: stable@vger.kernel.org # v7.3+
> > Cc: Matthew Brost <matthew.brost@intel.com>
> > Cc: Christian Koenig <christian.koenig@amd.com>
> > Cc: Huang Rui <ray.huang@amd.com>
> > Cc: Matthew Auld <matthew.auld@intel.com>
> > Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> > Cc: Alex Deucher <alexander.deucher@amd.com>
> > Cc: dri-devel@lists.freedesktop.org
> > Cc: amd-gfx@lists.freedesktop.org
> > Signed-off-by: Rogerio Lucas <rogeriolucas@gmail.com>
> > ---
> >  drivers/gpu/drm/ttm/ttm_pool.c | 5 -----
> >  1 file changed, 5 deletions(-)
> > 
> > diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
> > index 1bf37023..48a7d5b6 100644
> > --- a/drivers/gpu/drm/ttm/ttm_pool.c
> > +++ b/drivers/gpu/drm/ttm/ttm_pool.c
> > @@ -183,11 +183,6 @@ static struct page *ttm_pool_alloc_page(struct ttm_pool *pool, gfp_t gfp_flags,
> >         if (order && beneficial_order && order != beneficial_order)
> >                 gfp_flags &= ~__GFP_RECLAIM;
> > 
> > -       if (beneficial_order && order == beneficial_order) {
> > -               gfp_flags &= ~__GFP_NORETRY;
> > -               gfp_flags |= __GFP_RETRY_MAYFAIL;
> > -       }
> > -
> >         if (!ttm_pool_uses_dma_alloc(pool)) {
> >                 p = alloc_pages_node(pool->nid, gfp_flags, order);
> >                 if (p) {
> > --
> > 2.56.1
> > 
> 
