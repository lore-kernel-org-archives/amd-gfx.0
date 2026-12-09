Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A68D0606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 02:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c991b1lX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8265010FF8D;
	Wed,  9 Dec 2026 02:20:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E447F10EBBD;
 Wed,  9 Dec 2026 02:20:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796782833; x=1828318833;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=TvL+24BDjMTuClQLP9kMcae2GEv2y/MWIQTsc7HSNUo=;
 b=c991b1lX4E9uGdUfJlb1u7mUuxnmVswL5eSYw41SYf1zeJCi3CGwTxn2
 cwQnqVCoMUU+uTp0H8N4gSBF+iYUYmQz0AXrLcLR1hFfj0OCRiUYwIupJ
 hrtMKSjT/uzraLVtazx8kwiO1mGClSunSCMJADIsdYKdoHPEau9gnCHdE
 2XuJau4BmS6hyBATpArtz1LBOfhvpp1FKyEV8uYsuTkcpWwiL1zu+Zf/z
 WBou1frIrtIGtqAoYuLkZUAmDFz17BiNSfaHaAYyDsRsRrnjcEz75+9qp
 SLiD0UBANkrjdfWgarLglrGWbWxCDMedq137Mu8Wk09O7BFVVoLve35Im w==;
X-CSE-ConnectionGUID: eXHN0h3dRvCzbury2lBD3w==
X-CSE-MsgGUID: wW/d6FZaSEWqX4ViiGKkjw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5632049"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5632049"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 18:20:32 -0800
X-CSE-ConnectionGUID: Gzz41L6IQyO12AhXx38ZKQ==
X-CSE-MsgGUID: a5nA/hhMStukuwDO9LHrrw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15555870"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 18:20:29 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 18:20:28 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 18:20:28 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.43) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 18:20:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cyOWZhum5oOKu1xeiMvLRVnFJ4Wx+Z7xD+iRUi6SLuIEqmzImPM0/h2SyY3/PGmKjHbH3nQYGdKELvHgBIWAvLL0MUt5E2dMKzSHKrtclxls3d441/g+nCFMEaypGwItSg79pgyg91z5NU/bAoqFCJga4UkNNrgVYC7Iedx2C/hmikrquZR7TgIJ9V2pxFzyO2IiwjekVvSjdoE3fREYZWU8kVVLpAcnZWvi8X0ywZnK5+F3ingsvwLbSz8OxXGyQSsjoNYnOLuKXJ0RDLcQHC4CnY27eIgZqh7tvJ9osVFHrUNvLFFSuCt5MAT7dniW9OD9d3jrqmdgo1/IPjuucw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GNSNXvNmYI4ey+YDwKM9omS2N/GeVD5Bp+hqfrOmWlE=;
 b=phUY704PN9AJ7AUR430zjLQBwqoDMzo6kFIM7OpK6+ETedwAkyKxix+swJ94abHHWo3JnOtd9Tf/8T9Sje92VlzLfjmpBc9jvtfJkV+//fbsjS6B1Lt1EFxCdIFAvdkuXsFR0c5VQCQYZycT2rgPkAHP3wtbepT9TGSJgenIb+onuY3XODCPgoej6H+VHroD3GSLtrZiScupOAxJ/PVbhBCT+IKGzmj8xDKXrZ4PWEaxlUvfs9u3SIjh7UqsFPMEk72wHFaVcvFE058eaYAtpW0TPHJMjvTFtrnOrpoOPgcT14XzIP2eDo/c6Exvj9tVB1km6VjTJtENdk0T+o1RcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by DSVPR11MB9719.namprd11.prod.outlook.com (2603:10b6:8:352::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 02:20:20 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 02:20:20 +0000
Date: Tue, 8 Dec 2026 18:20:18 -0800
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
Message-ID: <axi64jll2w2eZv6F@gsse-cloud1.jf.intel.com>
References: <20261205024457.1581691-1-rogeriolucas@gmail.com>
 <20261205024457.1581691-2-rogeriolucas@gmail.com>
 <c07206c0-bf5c-459a-b4e1-529dc9ca1cf2@amd.com>
 <axdHLT36cCyl7AND@gsse-cloud1.jf.intel.com>
 <5b549efb-577e-4721-aab9-d66b565b6077@amd.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <5b549efb-577e-4721-aab9-d66b565b6077@amd.com>
X-ClientProxiedBy: MW4PR04CA0128.namprd04.prod.outlook.com
 (2603:10b6:303:84::13) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|DSVPR11MB9719:EE_
X-MS-Office365-Filtering-Correlation-Id: 98dc8cb6-faab-4b04-dcca-08df559af8f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|7416014|18002099003|22082099003|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261021121427099003|261022105027099003|261021123027099003|261102123227099003|261009221227099003|261009223327099003|261009220027099003|261009223027099003|261009221727099003|6133799003|11063799006|5023799004|4143699003|13003099007;
X-Microsoft-Antispam-Message-Info: LKVnSmQaz1xNVVrY+rGELpNKNe2RnICPRItCKUUTpGSqw7UIqIN7ftVXCtpob/TwYv9AKfROejPG6gGUTLZuBsN9SfoHaluY6mhJIxRoXfUQJVuTdh8LmiTsQIZ3TotM2GRHYiWoOniQ1Q+Yt4Ioi8kj6ynYjnMffBPBxuzMFTybBk1viatqmClrjEFgpROZTDQMOCCoceYvsXXsaThUb+bkb67YsxLyMblNCWoyoQr5ohOZ84k4qqaOzsMo8brAB311g0QrAvV3lgUSAGDhnLtBAgNUyBOoXkmjWk8dMMH6Mpn+a8ExU9cjZzUIrck788ZuzRanrA+gQGBlNUcL4XzgXtimIyMajaKbQwSIpduNfWinGWd6dmP+wVhgKs6eyQRvtkJBAXoNQS0DBmlPLdXxDR/L8snJBR0ErCI+seFJ7wO/FcJI4tUOVYLBidBxHXjUqxITO6v94zaTAESEyQkq2HxgkmylHXug4qHELPDgMd6m1Q+40pQ96iYqMH6dPZgUNkFJrKG+1ijeopRX+o6FPYn+xbCIz4FjxtobmLXECNnXSIty1Px1Uk37obU9qScvqaGwnyG5xSiiZw+6zXPA+lBwhZabvDylL8uhra1MCu9+Ycdk1BY1NjYGdseZ
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021121427099003)(261022105027099003)(261021123027099003)(261102123227099003)(261009221227099003)(261009223327099003)(261009220027099003)(261009223027099003)(261009221727099003)(6133799003)(11063799006)(5023799004)(4143699003)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?8W0TurPcWFScMgtgI+Ku05hEXYHPHCmEoMD14EFw+IZmdB6P/uNBZwspxa?=
 =?iso-8859-1?Q?vxLP9gBxeZmM8SUMzeWmmUeZomQOvsOGiNvVTMq7HiTzia2a/o3pzUdM9R?=
 =?iso-8859-1?Q?ubsJ7io5sXbocYWAXKJquIXiknMkB+J+aDtGeZ89Hib2Vjhr+D2zyCAEqc?=
 =?iso-8859-1?Q?fSwam2/a/F/w+qTrFi937inwS9ZHRwMa758wBkZ0IX7LglFWAUlx3yScZj?=
 =?iso-8859-1?Q?PwQlyQ6DUD1yhTPOuTRNxIMuzwfCZOLYW+Ls1VR3TQl6fLTsmbM2intY4Q?=
 =?iso-8859-1?Q?7dwDU1vjdMpSDX3SLpjfbbK6abKpxuyq34oIJcm1mCf5IDTVe5Bll+E3Sg?=
 =?iso-8859-1?Q?PiGrhkNM0yLTldWqprOK3Ae5idU9q67XNkLe7sDGR5JFJ7ew/oxNkJ9bTX?=
 =?iso-8859-1?Q?dRTUbgUUaOEyAw1z57ThCw0uzJ/wLyRixMc1xJ0zOAx6eObC49+2BU+pWJ?=
 =?iso-8859-1?Q?5nTCxzxLd3medG0WfGeKdE/OmdJe54mJAkyGbmVyX6RGOAv1xITnga/5uH?=
 =?iso-8859-1?Q?ZM+O4ANNfH6/L5DUHRJ+juNmxuxy6nfD3DHZ0gcAC7SxS/99Pf7SJQqx+k?=
 =?iso-8859-1?Q?oJNrdN3Nmfdvx1eVQb7QvzGt4dUaVf/IKG5ydLlI2JVZCmzucpHa7TJ9/s?=
 =?iso-8859-1?Q?egmz9lMgdO+g4U11mA0e9CMFGhC7v496YHe6h6wzptMwv3N1/HqsuFZZXG?=
 =?iso-8859-1?Q?uvqEMB1RGEiugE0FgJtM0yTcEpLRj4fSNsSx+WCpeo1dkVkrF81935NAKG?=
 =?iso-8859-1?Q?+Q4W/TQvAwzSMNWPDUORaKLpJEKHGaIz/OdsZBcHYjEd4Y2ldrI4YXslMa?=
 =?iso-8859-1?Q?q3JWztOldxCgE+N4+wfDeCQPBHPy43YTNvBsL1igkLREY090A0ia5USpzq?=
 =?iso-8859-1?Q?ohL/Plq3xPRvK6yAbOSg5rGLo+L1BezLJYMwtr8KnV7VWDpCAMCJefHNhy?=
 =?iso-8859-1?Q?ehaA4rmPBc2BhVUOtkMSh+Yjo9MMd2OuQ1LQfno6aJX/igII+g6e/FA+Wf?=
 =?iso-8859-1?Q?T6kqzCusUPaMq+doA/qJryVRMm0BCJNHtSKesl/B33HtWcfntUrB41n22j?=
 =?iso-8859-1?Q?GjYRdRozNh/zuiPRcgIKGuG2o193Krz01BtuktwcaLANMYHb/iQZLu9L9A?=
 =?iso-8859-1?Q?E8/T4KVRjL6Vmu4Y93gCwPJRx+LMRElTANuODLPcr9WgUyxo8e91lw6xL9?=
 =?iso-8859-1?Q?9eRd+8o547OWqsNfodKdDk1hGtWNgklt+hySzDFx6TVLsuRK7Y60fSzPgh?=
 =?iso-8859-1?Q?yAtoWi0DhMjCBh4VtQyy5+asTOcma3WgPVmpEDPRNEu8VK/dLV6h9z+0XR?=
 =?iso-8859-1?Q?CvpC4LgAjIHit1NhGiYlmFmWRpYnDUwNZNaopyiU1u7Pxh32JRavNXdUOX?=
 =?iso-8859-1?Q?tBkmhMVcoAR4hxKmNegWqd8hN9eIw8YUc75Ckz9k6fhad7lxyFtdGVob6f?=
 =?iso-8859-1?Q?yGNKIttdqRHBhqztt5Lji29Pbcno09QNE51+SonaBb0Jqleyp0YcMCJc/o?=
 =?iso-8859-1?Q?DRk4TtQ4/BoUq//vrtyb6KS4dEs3THvHXxRoKifoOyM0jtZ2iGi8enQFt3?=
 =?iso-8859-1?Q?j8oq3+iygqQygGg6nKrtHq3MGjLDscmpT0sB6t8BfKJ5e4mYuAuYbRh4j0?=
 =?iso-8859-1?Q?2Xg6ApYlMfsNPJjg2mIJvjS0N3tXeToJFaVTnaLlO8dmkP4Rh0w+2v5XTY?=
 =?iso-8859-1?Q?jbVWp3AZXJzT1iG4xpqG2fT5nKXzeZ0hq1DAysGFovmGld560UVwCiDv+a?=
 =?iso-8859-1?Q?47eVvsRzXNCj1JaPL5MgTAZxfdVmAmTYsyNd55LPahFHvfKvlIvZEEG1kp?=
 =?iso-8859-1?Q?v9GfDeDIqg=3D=3D?=
X-Exchange-RoutingPolicyChecked: W7bG2mhXVJ0fpb2xrPmixLP+AETEx6hnl231+d5f6tuojdV8xbmgRQ2bJ4OKy4JJxxap6mua3WwtPcTe7Wp8f8AtWotQKWSxA6KwdhIvXuhz17WfHxHsZoz52dRe1xLSUeweuNgkEwrZvS39C34Od1FamcslkDbEYOphshVb89hK/QYzuT7Ke0ow/NEIDlYw27vn2rkvMisG92pPMWurSwzRkGa4EPSCt/+nRgt25zmNudT71VJa2Bi9BuEIqOzk74KnXgyWfa4qjAgin7glsy6F/5dS3kvekexmRA2fmPWH3CIr2J764q9pej1NRqYNFvC44ak6eX47koy1gDSmzg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 98dc8cb6-faab-4b04-dcca-08df559af8f5
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 02:20:20.2379 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qeReEq51mFU4et7LfwBgE7e7BoGeO+lmG581qPKIVh4JmA27pEqw2HQ0srFJlLZWLTEZZMraO0M38pDx/1Wf2A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR11MB9719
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

On Tue, Dec 08, 2026 at 09:35:46AM +0100, Christian König wrote:
> On 12/8/26 00:54, Matthew Brost wrote:
> > On Mon, Dec 07, 2026 at 09:24:54AM +0100, Christian König wrote:
> >> On 12/5/26 03:44, Rogerio Lucas wrote:
> >>> This reverts commit dd8dde5745eaf7509d5565d539d0c0bf4148bfe7.
> >>>
> >>> With __GFP_RETRY_MAYFAIL instead of __GFP_NORETRY, an allocation at the
> >>> beneficial order no longer fails fast when compaction cannot form a
> >>> block. It enters direct reclaim and the reclaim/compaction retry loops,
> >>> for every chunk of every new BO.
> >>>
> >>> amdgpu sets the beneficial order to 2 MiB, and on APUs most BOs are
> >>> system memory. On a Radeon 610M with fragmented memory, the compositor
> >>> enters direct reclaim at order 9 from amdgpu_gem_create_ioctl(), and the
> >>> cursor and window switching stall. Seen on distribution kernels, with
> >>> kwin_wayland and plasmashell on 7.3-rc4 and with gnome-shell on 7.3.5:
> >>> 87 direct reclaims in 15 s, all order 9 with gfp_flags 0x386dc2, the
> >>> gnome-shell cgroup spending up to 514 ms of each second stalled on
> >>> memory with its main thread running in reclaim and compaction rather
> >>> than blocked.
> >>>
> >>> With one page pinned per pageblock on 7.3-rc6, 64 order-9 allocations
> >>> with the TTM flags took 12 ms at the median and up to 321 ms with this
> >>> commit, against 0.1 ms without it. Each run reclaimed about 280 MiB
> >>> directly, pushed about 0.4 GiB to swap, and the retries got one 2 MiB
> >>> page in 128 attempts.
> >>
> >> Clear NAK from my side. This is perfectly intended behavior for amdgpu.
> >>
> > 
> > I will say we have seen this on some Googlebook products based on Intel
> > devices, which is the entire motivation behind this large TTM/Xe series
> > [1]. This series should provide all the necessary TTM hooks for AMDGPU
> > to implement a defragmenter similar to Xe's, which I highly recommend.
> > Doing so allows reclaim to be moved entirely out of the foreground path
> > (i.e., page flips will not be missed due to reclaim activity). In the
> > background, memory that is not ideally placed can then be iteratively
> > shuffled around, with reclaim entered in a way that avoids impacting
> > page-flip deadlines.
> > 
> > With that, I don't think a revert here is the right solution.
> 
> Yeah essentially I think we need to move this out of the drivers into common functionality.
> 

Agreed, and I've put together a PoC of what that could look like (last
13 patches on new patches rebased on my public series):

https://gitlab.freedesktop.org/mbrost/xe-kernel-driver-svn-perf-6-15-2025/-/commits/defrag-rebase.12.3.26.feedback.amdgpu

To be clear, this is intended as a follow-up once the baseline series
[1] is in, not a blocker for it. The baseline series only adds the TTM
hooks the defragmenter needs (beneficial-order fallback tracking, pool
preallocation, TEMPORARY placement moves, ...) plus the Xe user, and
stands on its own.

On top of the baseline series, the branch is structured as:

 1. An amdgpu defragmenter implemented directly in the driver, mirroring
    Xe's, to show the TTM hooks are sufficient for a second driver.
 2. A common TTM component (struct ttm_defrag: tracking list, worker,
    budget/backoff, the per-BO prealloc -> validate flow) with driver
    policy behind a small ttm_defrag_ops.
 3. amdgpu, then Xe, converted to it. The amdgpu glue ends up at ~180
    lines (eligibility, which pool, reset / buffer-funcs / runtime PM
    gating).

I'm aware 2/3 is a midlayer, and midlayers have historically been
frowned upon in DRM, so I've kept it as a separate step. If the
consensus is that each driver should own its defragmenter and only
share the TTM hooks and helpers, we stop after step 1 and lose nothing.
If it is acceptable, both drivers converge on one implementation. I
don't have a strong opinion either way and would like to hear what you
and others think.

The amdgpu parts are compile tested only - I don't have AMD hardware -
so I'd appreciate it if someone on your side could give it a spin on an
APU. A few ways to do that, from easiest to most realistic:

 - TTM fault injection: the baseline series adds a
   beneficial_order_fault_inject attribute under
   /sys/kernel/debug/ttm/ that fails beneficial-order allocations on
   demand. With it you can make BOs fall back to small pages without
   actually fragmenting memory and watch the defragmenter (debugfs
   stats / dmesg) upgrade them.

 - Port the Xe defrag IGT [2] to amdgpu (a decent LLM should be able to
   this): https://patchwork.freedesktop.org/series/169723/

 - Real-world A/B: I can share the programs I use to fragment memory.
   Fragment the system, run various 3D benchmarks, and watch the
   defragmenter go to work. Then compare scores between the
   defragmenter on and foreground reclaim off with no background
   defragmentation (the "off_backoff" mode in the branch). The
   difference is the cost of running on 4K pages, which is exactly
   what the defragmenter wins back without stalling the foreground.

> But saying that I absolutely don't like the approach XE is taking here.
> 
> We need to push the pressure down into the core memory management and not start defragmenting allocations in the driver.
>

I don't think the core MM can do this, for a few reasons.

1. TTM pages aren't movable.

   Pool pages are allocated without __GFP_MOVABLE, have no
   movable_operations and are not on the LRU, so compaction cannot
   migrate them at all. Every unmovable GPU allocation landing in a
   pageblock is part of the fragmentation problem, not something
   compaction can fix.

   Making them movable isn't a small step either. Migrating a GPU page
   means waiting on the dma-fences of every BO the page backs,
   invalidating GPU PTEs (PPGTT / GART) and IOMMU mappings, and then
   rebinding. That is a dma-fence wait in the migration path - the same
   reason long-term pinned pages are kept out of ZONE_MOVABLE / CMA.

2. Compaction only creates free blocks; it cannot upgrade a BO.

   Even if compaction succeeds perfectly, the BO that already got 4K
   pages stays on 4K pages. Turning that BO into 2M-backed memory
   requires allocating a new 2M page, copying into it, and rebinding
   the GPU mapping - all under the BO's dma-resv. Only TTM / the driver
   can do that. The core MM has no notion of "this 2M of physical
   memory should be backing these 512 pages of this BO at this GPU
   alignment".

3. Only TTM knows where higher order is worth it.

   TTM knows each BO's beneficial order, how many of its pages are
   below it (ttm_tt_suboptimal_pages()), whether it is pinned,
   imported, userptr, scanout, purgeable, etc. A BO whose size isn't a
   multiple of 2M (say 3M) has a tail that can never use a 2M page, so
   reclaiming or compacting on its behalf is pure waste. The core MM
   sees an order-9 request and nothing else.

4. Direct reclaim/compaction in the allocating context is the problem,
   not the solution.

   Rogerio's numbers are what "push the pressure down to the core MM"
   looks like today: __GFP_RETRY_MAYFAIL at order 9 from
   amdgpu_gem_create_ioctl() -> ~280 MiB reclaimed and ~0.4 GiB pushed
   to swap per run, up to 321 ms per batch, one 2M page in 128 attempts,
   and the compositor stalled for up to ~0.5 s/s. We saw the same on
   Intel-based Chromebooks with missed page flips. Allocation latency in
   the ioctl path ends up directly on the compositor's frame deadline.

The defragmenter doesn't avoid the core MM, it changes *when* and
*from where* we ask it. The foreground allocation fails fast at the
beneficial order (as before dd8dde5745ea) and falls back. A background
worker - budgeted, backing off on failure, suspended while the device
is suspended - later asks the page allocator for 2M pages with reclaim
allowed, outside any latency-critical context. The copy and rebind run
on the GPU copy engine, pipelined behind the BO's fences. This is the
same split the core MM uses for THP: no compaction in the fault path,
with khugepaged collapsing to huge pages in the background.

Both halves of this are hard requirements for products like
Googlebooks. A missed page flip because the compositor is sitting in
direct reclaim in the allocation ioctl is completely unacceptable. It is
equally unacceptable to launch a game on a fragmented system and lose
FPS for the rest of the session because its BOs ended up on 4K pages and
we are now eating GPU TLB and IOMMU TLB misses. Failing fast in the
foreground alone gives you the second problem, and trying harder in the
foreground gives you the first. A background defragmenter addresses
both.

So I think the right solution is a defragmenter built on common TTM
support functions - what the baseline series adds, plus the few amdgpu
follow-ups in the branch above - and possibly a common defrag component
on top if people are OK with that. If you have a concrete core MM
mechanism in mind that addresses 1-3 above, I'm happy to look at it,
but that's a much bigger project involving mm folks, and users are
hitting these problems now.

Matt

[1] https://patchwork.freedesktop.org/series/180217/

> Regards,
> Christian.
> 
> > 
> > Matt
> > 
> > [1] https://patchwork.freedesktop.org/series/180217/ 
> > 
> >> Regards,
> >> Christian.
> >>
> >>>
> >>> Fixes: dd8dde5745ea ("drm/ttm/pool: Try harder for beneficial orders")
> >>> Cc: stable@vger.kernel.org # v7.3+
> >>> Cc: Matthew Brost <matthew.brost@intel.com>
> >>> Cc: Christian Koenig <christian.koenig@amd.com>
> >>> Cc: Huang Rui <ray.huang@amd.com>
> >>> Cc: Matthew Auld <matthew.auld@intel.com>
> >>> Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> >>> Cc: Alex Deucher <alexander.deucher@amd.com>
> >>> Cc: dri-devel@lists.freedesktop.org
> >>> Cc: amd-gfx@lists.freedesktop.org
> >>> Signed-off-by: Rogerio Lucas <rogeriolucas@gmail.com>
> >>> ---
> >>>  drivers/gpu/drm/ttm/ttm_pool.c | 5 -----
> >>>  1 file changed, 5 deletions(-)
> >>>
> >>> diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
> >>> index 1bf37023..48a7d5b6 100644
> >>> --- a/drivers/gpu/drm/ttm/ttm_pool.c
> >>> +++ b/drivers/gpu/drm/ttm/ttm_pool.c
> >>> @@ -183,11 +183,6 @@ static struct page *ttm_pool_alloc_page(struct ttm_pool *pool, gfp_t gfp_flags,
> >>>         if (order && beneficial_order && order != beneficial_order)
> >>>                 gfp_flags &= ~__GFP_RECLAIM;
> >>>
> >>> -       if (beneficial_order && order == beneficial_order) {
> >>> -               gfp_flags &= ~__GFP_NORETRY;
> >>> -               gfp_flags |= __GFP_RETRY_MAYFAIL;
> >>> -       }
> >>> -
> >>>         if (!ttm_pool_uses_dma_alloc(pool)) {
> >>>                 p = alloc_pages_node(pool->nid, gfp_flags, order);
> >>>                 if (p) {
> >>> --
> >>> 2.56.1
> >>>
> >>
> 
