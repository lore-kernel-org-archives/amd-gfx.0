Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27681606A32F
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 09:57:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jO3C53b+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 70D6711295F;
	Thu, 10 Dec 2026 09:56:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 874D910E1BC;
 Thu, 10 Dec 2026 09:56:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796896612; x=1828432612;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=4D32CzIdQo1211M/pnqi3oWIfSgIsPTLgaBXAOrgaHA=;
 b=jO3C53b+byGJL7mIzOMNRQ81vEefE0YygNjGHDbWEmIsQhU6lP4hWHMi
 vOnm37K4nQndJdce8l/Z724ZZ1XRXy/2Ocq+h7lVDST1BZ7T6s/nNKASc
 O2tYu+fusEgDeHUob8mYfBpYV2JxuhebcCGUqQyU7Kzrh9TVGeWYjBK7D
 HDD7I/oZZg2SGccjHpaOCGjh5/5cF8U0yzvRSpTXmmn6FK86wry/CxbVL
 tS2rnUjStvr9qksG4DgTgEN7xyBd7D1l4oPa2Fg1E5N4448hHqI6oCDZn
 6rW25vy8mAlmUUbmG4Jv41qlR6z0/uazFnYI38HhRapiRhQ+ySyVTAp1/ w==;
X-CSE-ConnectionGUID: +KxeQLRlSVeOTa900VXjyg==
X-CSE-MsgGUID: /AhHgD7nRYuUfCXJnrgsHw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5831416"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5831416"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 01:56:50 -0800
X-CSE-ConnectionGUID: VjBW1oi2TIWvgOEezrvrdg==
X-CSE-MsgGUID: TaRoKXc6Sn+SoGWcvrqjZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17278796"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 01:56:49 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 01:56:48 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 01:56:48 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.4) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 01:56:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oV9TxKsp4kA3URdWyNNK4QKWKxPlSlaRHftga+PKs/K+eoFYsOy33kXWDRjxwNLyOSSNsbkYpzKXTbfJ69h56br9/8VYaWwmXJkXgvuwE7NO66k85OVOo6U6C98ANFwCwp4dLId9DWyfrtGepphqoUqnCQHtviM61J4KlBKHUYKvP1VXEofyt/WdPsPCEpklRmlYq32xKbDSDZ389f8/FSsZMvlH13KnzNN72nb9P9a1ckBKp1Gh8SeapQDqEt+QvMvwt/cWxdHN7I8RvudkHNjDV8FZ9wKk6s6jt8l1i1mBN3BrdTQuJ0yigDYfEpxrI29OGO28zWabIg+HXCK5XQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4D32CzIdQo1211M/pnqi3oWIfSgIsPTLgaBXAOrgaHA=;
 b=pzgruR08kQLMhJDeXTZeuRxwl/YsjfPrjQYz9yMKfcoRsR4j/hMQpaqH7qRB5ZcHWmXmecQUWGXXaodKnb5+sAzjKMnE8Jv+51Q/PF4qNy/fjqAU9cchTuHyXyXJAELsYGiS/BbSzrVsr3YVuTShsVtsYz+z2Yyv/B3fb/4af+VqIvTNSoDPnBJIWes0+X76ZTSoL7CK8ElvslNkfJfVxdX8+H4Gg6UarnqwJS34Yp0ChQzLkwXgMs7lD4g4GnHJ2rcjMxW5rt4MRn4i6+0i+T8HBuSjSPHrfBbnBPkhUdNYfLIV2+TCcOaGdFKOT1NUj6FejndMQXLhJfTV5g9g4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com (2603:10b6:a03:2da::22)
 by BL1PR11MB6004.namprd11.prod.outlook.com (2603:10b6:208:390::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 09:56:39 +0000
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e]) by SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e%6]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 09:56:38 +0000
From: "Murthy, Arun R" <arun.r.murthy@intel.com>
To: Ville Syrjala <ville.syrjala@linux.intel.com>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
CC: "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Erwin
 Springer" <aot.lerwin@gmail.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>, =?utf-8?B?QW5kcsOpIEFsbWVpZGE=?=
 <andrealmeid@igalia.com>, Boris Brezillon <bbrezillon@kernel.org>,
 Christopher Snowhill <chris@kode54.net>, Dave Stevenson
 <dave.stevenson@raspberrypi.com>, Dharma Balasubiramani
 <dharma.b@microchip.com>, Dmitry Baryshkov <lumag@kernel.org>,
 "freedreno@lists.freedesktop.org" <freedreno@lists.freedesktop.org>, "Gustavo
 Padovan" <gustavo.padovan@collabora.com>, Huacai Chen
 <chenhuacai@kernel.org>, Icenowy Zheng <zhengxingda@iscas.ac.cn>, Jianmin Lv
 <lvjianmin@loongson.cn>, "linux-arm-msm@vger.kernel.org"
 <linux-arm-msm@vger.kernel.org>, "linux-mediatek@lists.infradead.org"
 <linux-mediatek@lists.infradead.org>, "linux-rockchip@lists.infradead.org"
 <linux-rockchip@lists.infradead.org>, "linux-tegra@vger.kernel.org"
 <linux-tegra@vger.kernel.org>, Liviu Dudau <liviu.dudau@arm.com>,
 =?utf-8?B?TWHDrXJhIENhbmFs?= <mcanal@igalia.com>, Manikandan Muralidharan
 <manikandan.m@microchip.com>, Maxime Ripard <mripard@kernel.org>, "Mingcong
 Bai" <jeffbai@aosc.io>, "nouveau@lists.freedesktop.org"
 <nouveau@lists.freedesktop.org>, Qianhai Wu <wuqianhai@loongson.cn>,
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, Simon Ser
 <contact@emersion.fr>, "wayland-devel@lists.freedesktop.org"
 <wayland-devel@lists.freedesktop.org>, Xaver Hugl <xaver.hugl@kde.org>, "Xi
 Ruoyao" <xry111@xry111.site>
Subject: RE: [PATCH 05/12] drm/atomic/uapi: Eliminate the confusing
 drm_atomic_check_prop_changes()
Thread-Topic: [PATCH 05/12] drm/atomic/uapi: Eliminate the confusing
 drm_atomic_check_prop_changes()
Thread-Index: AQHddaq3/Mi5aE36fkWJ5iDR5ZbA8LdWLHMA
Date: Thu, 10 Dec 2026 09:56:38 +0000
Message-ID: <SJ0PR11MB5039041045450FF7A31EEF8DBA542@SJ0PR11MB5039.namprd11.prod.outlook.com>
References: <20261116091130.13950-1-ville.syrjala@linux.intel.com>
 <20261116091130.13950-6-ville.syrjala@linux.intel.com>
In-Reply-To: <20261116091130.13950-6-ville.syrjala@linux.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB5039:EE_|BL1PR11MB6004:EE_
x-ms-office365-filtering-correlation-id: a23bca48-e67d-4785-f79c-08df56a3e26f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|7416014|366016|1800799024|23010399003|376014|38070700021|261026140227099003|261022105027099003|56012099006|261022075727099003|261009221227099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|261028144727099003|261022115727099003|22082099003|4143699003|11063799006|18002099003|10067099003;
x-microsoft-antispam-message-info: bl/M1bmSlPpiilShRz8o/pFvIZJGKaRVxICAtEnojxnhhzTJZK7df9nSjU44K5GqtMY2PO8QtV2Y0kVStf96xK7AG7w1wd/rQMRchPWGP7F/f8LPvkCdPbgRHlBZDLswEhIk3U4lXEvNkKFCC6v4tiuVpIzOB5+6btj28uxTBqFgD41Vm36mdkZ/NjYIjN7JjQWBeRfyA5vgkMQr9P/hQQVGjx33l9L6XtsvpcMK0kvAgeov4MRrUZufWS/Ioa7wnpqAlydElY86GjEh6ND4ZRBiLzlomr/J5Mo8LBeswE9IogsrLOI4i0v85CXIZ4VGLPx4fI5sZRPAv9XMkHDQYNQWBM04iA3mQdK5H5SMp5XBjLC30OoNjRVcJvpE5d+3YqSTiWHeg6LtPwa+B5y61SLrNw0JejIQtStGFEMNNTbP7EzYZxQLAphG2vKI3gicRpSpp1dAwzQ9gZoXatAYoYPBe0Bm2MINaKBDYa/kAKucJILxIb0ZrWxVpflDhOLTbfyOLqjb0sTmjZ6D58JgOgl9BwOYc6snfsvJheTPnkQ+YZWk3WKBcmZMGQGX2sf7vx2ZvfEgLorqXgKYXshyMts94be05WAubL7pqeyqDyYEsJVW74npWFCaRdTyqMgtbgZtlO7errSzYJQYwBEj0TiG6+V2/btO51+Kry1Q864ji4gKc5CU1dR5nCO5L1G1SYqtZ7Dy29BkI/ol1bjw7fRQE8GAzlFaDcCau5opl44=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(366016)(1800799024)(23010399003)(376014)(38070700021)(261026140227099003)(261022105027099003)(56012099006)(261022075727099003)(261009221227099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261028144727099003)(261022115727099003)(22082099003)(4143699003)(11063799006)(18002099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?alZWaEgydVBhYzBBY0FscDVPRlVsaVY3VU9XSmdkQ3laeWtHenRtaHpjWlds?=
 =?utf-8?B?alVTOFFyU2NXSVJ6UUUwWEViVUw2L01QMVdiMHpjZllMekg3SWJldDZTOVJq?=
 =?utf-8?B?dE5WZzF5VWFYeC94Rm90dmNWM2g0OE1aVTZmVjBhU1FZMXJ5WVpwRVNaQTlC?=
 =?utf-8?B?cUo3ZlVxREJ1OFR3eUsrWE5WT2wyZ2dJQUtzSnNaSis0VGlBY0czNThqN014?=
 =?utf-8?B?N0cvRGRFVXpTUFJRTG50a3JxeEl3RlMvNHQ1WXo0b2F3VFFxUEh2Q210MGZJ?=
 =?utf-8?B?UE1yU2RtL3J6ZWlhcEd3VFM3VG8ybWErQTBSMk9nOVBQUlJmYVlxMUxCV1E3?=
 =?utf-8?B?ZlVabFhlck91aGpIV2VJSmU4Q2kzQ012aGxqWDdYWDIxTXhJeng4SldvVk1K?=
 =?utf-8?B?YjJiTmU1RFdnWDNBZ1pCOXlYanZ0OHBTS3hyU1llYTU1VmgxUUs5eW8xMnpy?=
 =?utf-8?B?aHFjUmVibUZ1TGJlZkhFRFgyUVlMRWJVTWFRTWRJVWZTRlpmRm9yM0x4azB2?=
 =?utf-8?B?ZE5ZWmpBNEhNSkQ1UGJOMjFEdXV0SFY5N2M1SlA1eFlneDViUHVPaDdYbUpV?=
 =?utf-8?B?YklIckJKM25qSWphcGpCUElvTUl3YU9JcFpzYUFZOWF1NG80azdnK0NndUh1?=
 =?utf-8?B?bDBGWm1Ud1RzN0Z6MmlXUXpYRm5MbkdCMlF4Z2hMVjVqT0tLUm9KdDNPZW9z?=
 =?utf-8?B?U1RybDhaUFRRTkhJSDdQZkcrWkozV3c4cmJRNmRhY2NTelZtSDVBS3U1WmYy?=
 =?utf-8?B?RFdDb1NGem5MWUJhT2FSNVVYeUNaSk0wRndQcCszcFFNa3FFRWFBVVJJSTVV?=
 =?utf-8?B?NXF0OUhSUmVkem85ckxiUXB3M2lvVStxVFo0R1ByUVJJVVQyS0NuZCtmVjZ3?=
 =?utf-8?B?V202WEFtQUZwTjJlQ1pxVkJHOEZMTFU2c1V5NlpjRWwzVm5NZ2wxMnlWaXpF?=
 =?utf-8?B?cmptaWRTZUx2eGZUc2M1b24rMFhRdHFvMy9uemdReWpOaXlQdE5xK29GY2sr?=
 =?utf-8?B?NnZ1akp5ZlZicHZScDJkVGFEUWI1UDUvL0dVVys2eE1DUG1VZ1Z3WU5UVHdr?=
 =?utf-8?B?aGQvbGlQVEd5bWR1NU5DZDlXNXB5anNIT3k4WUpXbllDNUFEZEdnbG5GTUtK?=
 =?utf-8?B?UUh5NFpuZmwvL3h2Skp2QTdXSTNCbGpXUEZaazhTQ0c4TnhuQ2RvdUFwbDV3?=
 =?utf-8?B?TENRYmFLanlNOUZZeER1YVBYN1l2RWVkcEpwcnRDdXZJL1NWSS9zTTNENXVN?=
 =?utf-8?B?amhyOTh0U0Rqd1ZTeFBRNWxKOHZRU3REdHFZWklTWko5d1ErVFI1TlBIbWRG?=
 =?utf-8?B?M1Jvb290dGlHeUFzWnhrUHo3Q3N0ajVyckZqeEEzZHlQeTFiaWw0amJsVE9B?=
 =?utf-8?B?ZzcrOGhjYXdOTXk5ZEZLQ0c4WjRDVGVzNHQwVzkxWkc2S0JoU0ZDZWEwMXBk?=
 =?utf-8?B?elNrNjV4TGt1TGkyZzI4a1ZqOUQvWHlNYVljcVVpNENXZHg5ZHBxT0hkc2Zj?=
 =?utf-8?B?bzEyYkpQY0ZyQjJHRHE5UVlOanNWNmxqTVRvRUJqMHZIN3VHaDFuK09YWDdo?=
 =?utf-8?B?TEp4dXRiRWszWjh2b2FsOWRZTUsrL1RCeCs0ajdLVGFVWUd1a0VDYWhsV0Ny?=
 =?utf-8?B?SktpTzhDWlRBWHliU1kvNHN0QXdQTU9ud0NKU1MzazdLOURVbitPYVFsbzRW?=
 =?utf-8?B?VnYyRldFTDgzVFJmcFZ2bUFMN3NCRmRBYmZuQTNrQ2hGL29jcFlDS1A2MERt?=
 =?utf-8?B?NXFxMmcybmViRWpTblRta09LWExidnptVkd0Qk1wOUhNVUFMaVVDcEdUaTEr?=
 =?utf-8?B?WWczaHF2MHVwZUpjT0lLTlZkQnhIWUI4TTFuZ0swZTlIRHNKNncvb0xIWXVK?=
 =?utf-8?B?NjUxMzNtak9xMlhTUklNK0ZmR1hLRHRyOGE1RTVkZGc3WUV6aFc2R25KRzN1?=
 =?utf-8?B?bC9oQmVnbm80OW84QUUyQ2d4RGQ4c0gwVStITFZUemZmcm5OdGdjODhtam15?=
 =?utf-8?B?ZGxCNVo2NXE2VGR4am5lb2xWY2NtWWl2Y2VkbDlNQXNVb0haaDJiVGMzNjgy?=
 =?utf-8?B?UDI2YmJSVG1UUEN0UDBlaXVwc2cydGhFZ0RHSFNYYlZuN1J0UWJJakcyTVhY?=
 =?utf-8?B?Nm1YN3FrNmJocnNhaXBBM2hCKzZUVnJxZW8vQ2tZNXZYbjhIenUxaUVlU3FJ?=
 =?utf-8?B?eENKUE1JYTRjdkRaOFEyVHJncFlLQ21SNncxUVQvenlRWkFKWlV0Q0orY09a?=
 =?utf-8?B?U05PbE9OUnkwL0pMeVJ2SjZocm43SkpvL2F2QUhxUjBJOGpvYlkrWEhQN2lv?=
 =?utf-8?B?bmFLMTZqaWJpYWJVbHpOUFdINzdpTWVDQ1B6bG5Wd1VwakNXa3FPdz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: OxdACnOZiPlalF1Hxu8fAHt+f+nwuQvI5HTwsu/A0Y6Fb1QlGrk2jGBaLIG7FSFaG/UxFFwpZtTQqjxGYx8bOrZ422pfDNqjrVw5ajWa7YMDIPq4yD/Hcch0Uvv0cHg/oXAbdWYsG5HPwjZalpM1LXkNiivfm5BZFg4pq/ZBQ+kwoO/Tlj8zZI8aiSE4Ss2/7XUAif5MvaeNYFcF0TuxcuO7dWrc1lSvtdYYqf/fEIP5dDNU1FENnCkV3w7PBwZTCshWQxDooFpL/pPn6qxPSntk8h0Gh5QgnPY19Hav2Gklshx8RTiggY4OFKjJDExs4YX5GZwo67qC/BBRlbd0ew==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a23bca48-e67d-4785-f79c-08df56a3e26f
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 09:56:38.8046 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: hYKTwYClq86xGRWSV+paOGdx0yckNFM24gz0xWx7p9VgT6cIK/NursAseLrmIZEghEO/BKqM4g5JTgZsnIp0Xw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR11MB6004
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

DQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206IEludGVsLWdmeCA8aW50ZWwt
Z2Z4LWJvdW5jZXNAbGlzdHMuZnJlZWRlc2t0b3Aub3JnPiBPbiBCZWhhbGYgT2YgVmlsbGUNCj4g
U3lyamFsYQ0KPiBTZW50OiBNb25kYXksIE5vdmVtYmVyIDE2LCAyMDI2IDI6NDEgUE0NCj4gVG86
IGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmcNCj4gQ2M6IGludGVsLWdmeEBsaXN0cy5m
cmVlZGVza3RvcC5vcmc7IGludGVsLXhlQGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsgRXJ3aW4NCj4g
U3ByaW5nZXIgPGFvdC5sZXJ3aW5AZ21haWwuY29tPjsgYW1kLWdmeEBsaXN0cy5mcmVlZGVza3Rv
cC5vcmc7IEFuZHLDqQ0KPiBBbG1laWRhIDxhbmRyZWFsbWVpZEBpZ2FsaWEuY29tPjsgQm9yaXMg
QnJlemlsbG9uIDxiYnJlemlsbG9uQGtlcm5lbC5vcmc+Ow0KPiBDaHJpc3RvcGhlciBTbm93aGls
bCA8Y2hyaXNAa29kZTU0Lm5ldD47IERhdmUgU3RldmVuc29uDQo+IDxkYXZlLnN0ZXZlbnNvbkBy
YXNwYmVycnlwaS5jb20+OyBEaGFybWEgQmFsYXN1YmlyYW1hbmkNCj4gPGRoYXJtYS5iQG1pY3Jv
Y2hpcC5jb20+OyBEbWl0cnkgQmFyeXNoa292IDxsdW1hZ0BrZXJuZWwub3JnPjsNCj4gZnJlZWRy
ZW5vQGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsgR3VzdGF2byBQYWRvdmFuDQo+IDxndXN0YXZvLnBh
ZG92YW5AY29sbGFib3JhLmNvbT47IEh1YWNhaSBDaGVuIDxjaGVuaHVhY2FpQGtlcm5lbC5vcmc+
Ow0KPiBJY2Vub3d5IFpoZW5nIDx6aGVuZ3hpbmdkYUBpc2Nhcy5hYy5jbj47IEppYW5taW4gTHYN
Cj4gPGx2amlhbm1pbkBsb29uZ3Nvbi5jbj47IGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwub3Jn
OyBsaW51eC0NCj4gbWVkaWF0ZWtAbGlzdHMuaW5mcmFkZWFkLm9yZzsgbGludXgtcm9ja2NoaXBA
bGlzdHMuaW5mcmFkZWFkLm9yZzsgbGludXgtDQo+IHRlZ3JhQHZnZXIua2VybmVsLm9yZzsgTGl2
aXUgRHVkYXUgPGxpdml1LmR1ZGF1QGFybS5jb20+OyBNYcOtcmEgQ2FuYWwNCj4gPG1jYW5hbEBp
Z2FsaWEuY29tPjsgTWFuaWthbmRhbiBNdXJhbGlkaGFyYW4NCj4gPG1hbmlrYW5kYW4ubUBtaWNy
b2NoaXAuY29tPjsgTWF4aW1lIFJpcGFyZCA8bXJpcGFyZEBrZXJuZWwub3JnPjsNCj4gTWluZ2Nv
bmcgQmFpIDxqZWZmYmFpQGFvc2MuaW8+OyBub3V2ZWF1QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsg
UWlhbmhhaSBXdQ0KPiA8d3VxaWFuaGFpQGxvb25nc29uLmNuPjsgUmFzcGJlcnJ5IFBpIEtlcm5l
bCBNYWludGVuYW5jZSA8a2VybmVsLQ0KPiBsaXN0QHJhc3BiZXJyeXBpLmNvbT47IFNpbW9uIFNl
ciA8Y29udGFjdEBlbWVyc2lvbi5mcj47IHdheWxhbmQtDQo+IGRldmVsQGxpc3RzLmZyZWVkZXNr
dG9wLm9yZzsgWGF2ZXIgSHVnbCA8eGF2ZXIuaHVnbEBrZGUub3JnPjsgWGkgUnVveWFvDQo+IDx4
cnkxMTFAeHJ5MTExLnNpdGU+DQo+IFN1YmplY3Q6IFtQQVRDSCAwNS8xMl0gZHJtL2F0b21pYy91
YXBpOiBFbGltaW5hdGUgdGhlIGNvbmZ1c2luZw0KPiBkcm1fYXRvbWljX2NoZWNrX3Byb3BfY2hh
bmdlcygpDQo+IA0KPiBGcm9tOiBWaWxsZSBTeXJqw6Rsw6QgPHZpbGxlLnN5cmphbGFAbGludXgu
aW50ZWwuY29tPg0KPiANCj4gZHJtX2F0b21pY19jaGVja19wcm9wX2NoYW5nZXMoKSBpcyBhIHZl
cnkgY29uZnVzaW5nIGZvciBtYW55IHJlYXNvbnM6DQo+IC0gdGhlICdyZXQnIHByb3BhZ2F0aW9u
IHRocm91Z2ggaXQgaXMgY29tcGxldGVseSBub24tb2J2aW91cw0KPiAtIGZvciBwbGFuZXMgaXQg
cHJpbnRzIHRoZSBkZWJ1ZyBtZXNzYWdlIGFib3V0IHJlamVjdGluZyB0aGUNCj4gICB1cGRhdGUg
YmVmb3JlIHdlIGFjdHVhbGx5IGRlY2lkZSB3aGV0aGVyIHRoZSB1cGRhdGUgbmVlZHMNCj4gICB0
byBiZSByZWplY3RlZCBvciBub3QNCj4gLSB0aGUgZGVidWcgbWVzc2FnZSBpcyBhbHNvIHByaW50
ZWQgaWYgdGhlIHByb3BlcnR5IGRvZXNuJ3QNCj4gICBleGlzdCwgd2hpY2ggaXMgY29uZnVzaW5n
DQo+IC0gdGhlIGRlYnVnIG1lc3NhZ2UgbGFja3MgdGhlIEtNUyBvYmplY3QgdHlwZS9JRC9uYW1l
LA0KPiAgIHdoaWNoIGNvdWxkIGJlIGhlbHBmdWwgZHVyaW5nIGRlYnVnZ2luZw0KPiANCj4gSnVz
dCBnZXQgcmlkIG9mIHRoZSB3aG9sZSBkcm1fYXRvbWljX2NoZWNrX3Byb3BfY2hhbmdlcygpIGFu
ZCBkbyB0aGluZ3MgYnkNCj4gaGFuZC4NCj4gDQo+IEFsc28gcmVtb3ZlIHRoZSBkZWJ1ZyBtZXNz
YWdlIGZvciB0aGUgY2FzZSB3aGVyZSB0aGUgcHJvcGVydHkgZG9lc24ndCBleGlzdA0KPiBhcyBk
cm1fYXRvbWljXypfZ2V0X3Byb3BlcnR5KCkgd2lsbCBhbHJlYWR5IHByaW50IGl0cyBvd24gZGVi
dWcgbWVzc2FnZSBpbg0KPiB0aGF0IHNpdHVhdGlvbi4NCj4gDQo+IENjOiBhbWQtZ2Z4QGxpc3Rz
LmZyZWVkZXNrdG9wLm9yZw0KPiBDYzogQW5kcsOpIEFsbWVpZGEgPGFuZHJlYWxtZWlkQGlnYWxp
YS5jb20+DQo+IENjOiBCb3JpcyBCcmV6aWxsb24gPGJicmV6aWxsb25Aa2VybmVsLm9yZz4NCj4g
Q2M6IENocmlzdG9waGVyIFNub3doaWxsIDxjaHJpc0Brb2RlNTQubmV0Pg0KPiBDYzogRGF2ZSBT
dGV2ZW5zb24gPGRhdmUuc3RldmVuc29uQHJhc3BiZXJyeXBpLmNvbT4NCj4gQ2M6IERoYXJtYSBC
YWxhc3ViaXJhbWFuaSA8ZGhhcm1hLmJAbWljcm9jaGlwLmNvbT4NCj4gQ2M6IERtaXRyeSBCYXJ5
c2hrb3YgPGx1bWFnQGtlcm5lbC5vcmc+DQo+IENjOiBmcmVlZHJlbm9AbGlzdHMuZnJlZWRlc2t0
b3Aub3JnDQo+IENjOiBHdXN0YXZvIFBhZG92YW4gPGd1c3Rhdm8ucGFkb3ZhbkBjb2xsYWJvcmEu
Y29tPg0KPiBDYzogSHVhY2FpIENoZW4gPGNoZW5odWFjYWlAa2VybmVsLm9yZz4NCj4gQ2M6IElj
ZW5vd3kgWmhlbmcgPHpoZW5neGluZ2RhQGlzY2FzLmFjLmNuPg0KPiBDYzogaW50ZWwtZ2Z4QGxp
c3RzLmZyZWVkZXNrdG9wLm9yZw0KPiBDYzogaW50ZWwteGVAbGlzdHMuZnJlZWRlc2t0b3Aub3Jn
DQo+IENjOiBKaWFubWluIEx2IDxsdmppYW5taW5AbG9vbmdzb24uY24+DQo+IENjOiBsaW51eC1h
cm0tbXNtQHZnZXIua2VybmVsLm9yZw0KPiBDYzogbGludXgtbWVkaWF0ZWtAbGlzdHMuaW5mcmFk
ZWFkLm9yZw0KPiBDYzogbGludXgtcm9ja2NoaXBAbGlzdHMuaW5mcmFkZWFkLm9yZw0KPiBDYzog
bGludXgtdGVncmFAdmdlci5rZXJuZWwub3JnDQo+IENjOiBMaXZpdSBEdWRhdSA8bGl2aXUuZHVk
YXVAYXJtLmNvbT4NCj4gQ2M6IE1hw61yYSBDYW5hbCA8bWNhbmFsQGlnYWxpYS5jb20+DQo+IENj
OiBNYW5pa2FuZGFuIE11cmFsaWRoYXJhbiA8bWFuaWthbmRhbi5tQG1pY3JvY2hpcC5jb20+DQo+
IENjOiBNYXhpbWUgUmlwYXJkIDxtcmlwYXJkQGtlcm5lbC5vcmc+DQo+IENjOiBNaW5nY29uZyBC
YWkgPGplZmZiYWlAYW9zYy5pbz4NCj4gQ2M6IG5vdXZlYXVAbGlzdHMuZnJlZWRlc2t0b3Aub3Jn
DQo+IENjOiBRaWFuaGFpIFd1IDx3dXFpYW5oYWlAbG9vbmdzb24uY24+DQo+IENjOiBSYXNwYmVy
cnkgUGkgS2VybmVsIE1haW50ZW5hbmNlIDxrZXJuZWwtbGlzdEByYXNwYmVycnlwaS5jb20+DQo+
IENjOiBTaW1vbiBTZXIgPGNvbnRhY3RAZW1lcnNpb24uZnI+DQo+IENjOiB3YXlsYW5kLWRldmVs
QGxpc3RzLmZyZWVkZXNrdG9wLm9yZw0KPiBDYzogWGF2ZXIgSHVnbCA8eGF2ZXIuaHVnbEBrZGUu
b3JnPg0KPiBDYzogWGkgUnVveWFvIDx4cnkxMTFAeHJ5MTExLnNpdGU+DQo+IFNpZ25lZC1vZmYt
Ynk6IFZpbGxlIFN5cmrDpGzDpCA8dmlsbGUuc3lyamFsYUBsaW51eC5pbnRlbC5jb20+DQo+IC0t
LQ0KTG9va3MgZ29vZCB0byBtZS4NCkkgZmVlbCB0aGlzIGNoYW5nZS9wYXRjaCBpcyB0cml2aWFs
IGFuZCBjYW4gYmUgdGFrZSBvdXQgb2YgdGhlIHNlcmllcyBhcyBtb3N0IG9mIHRoZSBvdGhlciBw
YXRjaGVzIGluIHRoaXMgc2VyaWVzIGlzIGRvY3VtZW50YXRpb24gY2hhbmdlIG9yIG5hbWUgY2hh
bmdlLg0KDQpSZXZpZXdlZC1ieTogQXJ1biBSIE11cnRoeSA8YXJ1bi5yLm11cnRoeUBpbnRlbC5j
b20+DQoNClRoYW5rcyBhbmQgUmVnYXJkcywNCkFydW4gUiBNdXJ0aHkNCi0tLS0tLS0tLS0tLS0t
LS0tLS0tDQo+ICBkcml2ZXJzL2dwdS9kcm0vZHJtX2F0b21pY191YXBpLmMgfCA1MSArKysrKysr
KysrKysrKysrKysrLS0tLS0tLS0tLS0tDQo+ICAxIGZpbGUgY2hhbmdlZCwgMzEgaW5zZXJ0aW9u
cygrKSwgMjAgZGVsZXRpb25zKC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJt
L2RybV9hdG9taWNfdWFwaS5jDQo+IGIvZHJpdmVycy9ncHUvZHJtL2RybV9hdG9taWNfdWFwaS5j
DQo+IGluZGV4IGViMDAyNzk5NDk3Yy4uMmVhMDNiNGIwYmU5IDEwMDY0NA0KPiAtLS0gYS9kcml2
ZXJzL2dwdS9kcm0vZHJtX2F0b21pY191YXBpLmMNCj4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2Ry
bV9hdG9taWNfdWFwaS5jDQo+IEBAIC0xMTk0LDE5ICsxMTk0LDYgQEAgaW50IGRybV9hdG9taWNf
Y29ubmVjdG9yX2NvbW1pdF9kcG1zKHN0cnVjdA0KPiBkcm1fYXRvbWljX2NvbW1pdCAqc3RhdGUs
DQo+ICAJcmV0dXJuIHJldDsNCj4gIH0NCj4gDQo+IC1zdGF0aWMgaW50IGRybV9hdG9taWNfY2hl
Y2tfcHJvcF9jaGFuZ2VzKGludCByZXQsIHVpbnQ2NF90IG9sZF92YWwsIHVpbnQ2NF90DQo+IHBy
b3BfdmFsdWUsDQo+IC0JCQkJCSBzdHJ1Y3QgZHJtX3Byb3BlcnR5ICpwcm9wKQ0KPiAtew0KPiAt
CWlmIChyZXQgIT0gMCB8fCBvbGRfdmFsICE9IHByb3BfdmFsdWUpIHsNCj4gLQkJZHJtX2RiZ19h
dG9taWMocHJvcC0+ZGV2LA0KPiAtCQkJICAgICAgICJbUFJPUDolZDolc10gTm8gcHJvcCBjYW4g
YmUgY2hhbmdlZCBkdXJpbmcNCj4gYXN5bmMgZmxpcFxuIiwNCj4gLQkJCSAgICAgICBwcm9wLT5i
YXNlLmlkLCBwcm9wLT5uYW1lKTsNCj4gLQkJcmV0dXJuIC1FSU5WQUw7DQo+IC0JfQ0KPiAtDQo+
IC0JcmV0dXJuIDA7DQo+IC19DQo+IC0NCj4gIGludCBkcm1fYXRvbWljX3NldF9wcm9wZXJ0eShz
dHJ1Y3QgZHJtX2F0b21pY19jb21taXQgKnN0YXRlLA0KPiAgCQkJICAgIHN0cnVjdCBkcm1fZmls
ZSAqZmlsZV9wcml2LA0KPiAgCQkJICAgIHN0cnVjdCBkcm1fbW9kZV9vYmplY3QgKm9iaiwNCj4g
QEAgLTEyMzUsOCArMTIyMiwxNiBAQCBpbnQgZHJtX2F0b21pY19zZXRfcHJvcGVydHkoc3RydWN0
DQo+IGRybV9hdG9taWNfY29tbWl0ICpzdGF0ZSwNCj4gIAkJaWYgKGFzeW5jX2ZsaXApIHsNCj4g
IAkJCXJldCA9IGRybV9hdG9taWNfY29ubmVjdG9yX2dldF9wcm9wZXJ0eShjb25uZWN0b3IsDQo+
IGNvbm5lY3Rvcl9zdGF0ZSwNCj4gIAkJCQkJCQkJcHJvcCwNCj4gJm9sZF92YWwpOw0KPiAtCQkJ
cmV0ID0gZHJtX2F0b21pY19jaGVja19wcm9wX2NoYW5nZXMocmV0LCBvbGRfdmFsLA0KPiBwcm9w
X3ZhbHVlLCBwcm9wKTsNCj4gLQkJCWJyZWFrOw0KPiArCQkJaWYgKHJldCkNCj4gKwkJCQlicmVh
azsNCj4gKw0KPiArCQkJaWYgKG9sZF92YWwgIT0gcHJvcF92YWx1ZSkgew0KPiArCQkJCWRybV9k
YmdfYXRvbWljKHByb3AtPmRldiwNCj4gKwkJCQkJICAgICAgICJbUFJPUDolZDolc10gTm8gcHJv
cCBjYW4gYmUNCj4gY2hhbmdlZCBkdXJpbmcgYXN5bmMgZmxpcFxuIiwNCj4gKwkJCQkJICAgICAg
IHByb3AtPmJhc2UuaWQsIHByb3AtPm5hbWUpOw0KPiArCQkJCXJldCA9IC1FSU5WQUw7DQo+ICsJ
CQkJYnJlYWs7DQo+ICsJCQl9DQo+ICAJCX0NCj4gDQo+ICAJCXJldCA9IGRybV9hdG9taWNfY29u
bmVjdG9yX3NldF9wcm9wZXJ0eShjb25uZWN0b3IsDQo+IEBAIC0xMjU3LDggKzEyNTIsMTYgQEAg
aW50IGRybV9hdG9taWNfc2V0X3Byb3BlcnR5KHN0cnVjdA0KPiBkcm1fYXRvbWljX2NvbW1pdCAq
c3RhdGUsDQo+ICAJCWlmIChhc3luY19mbGlwKSB7DQo+ICAJCQlyZXQgPSBkcm1fYXRvbWljX2Ny
dGNfZ2V0X3Byb3BlcnR5KGNydGMsIGNydGNfc3RhdGUsDQo+ICAJCQkJCQkJICAgcHJvcCwgJm9s
ZF92YWwpOw0KPiAtCQkJcmV0ID0gZHJtX2F0b21pY19jaGVja19wcm9wX2NoYW5nZXMocmV0LCBv
bGRfdmFsLA0KPiBwcm9wX3ZhbHVlLCBwcm9wKTsNCj4gLQkJCWJyZWFrOw0KPiArCQkJaWYgKHJl
dCkNCj4gKwkJCQlicmVhazsNCj4gKw0KPiArCQkJaWYgKG9sZF92YWwgIT0gcHJvcF92YWx1ZSkg
ew0KPiArCQkJCWRybV9kYmdfYXRvbWljKHByb3AtPmRldiwNCj4gKwkJCQkJICAgICAgICJbUFJP
UDolZDolc10gTm8gcHJvcCBjYW4gYmUNCj4gY2hhbmdlZCBkdXJpbmcgYXN5bmMgZmxpcFxuIiwN
Cj4gKwkJCQkJICAgICAgIHByb3AtPmJhc2UuaWQsIHByb3AtPm5hbWUpOw0KPiArCQkJCXJldCA9
IC1FSU5WQUw7DQo+ICsJCQkJYnJlYWs7DQo+ICsJCQl9DQo+ICAJCX0NCj4gDQo+ICAJCXJldCA9
IGRybV9hdG9taWNfY3J0Y19zZXRfcHJvcGVydHkoY3J0YywNCj4gQEAgLTEyODEsMTIgKzEyODQs
MTggQEAgaW50IGRybV9hdG9taWNfc2V0X3Byb3BlcnR5KHN0cnVjdA0KPiBkcm1fYXRvbWljX2Nv
bW1pdCAqc3RhdGUsDQo+ICAJCQkvKiBuby1vcCBjaGFuZ2VzIGFyZSBhbHdheXMgYWxsb3dlZCAq
Lw0KPiAgCQkJcmV0ID0gZHJtX2F0b21pY19wbGFuZV9nZXRfcHJvcGVydHkocGxhbmUsDQo+IHBs
YW5lX3N0YXRlLA0KPiAgCQkJCQkJCSAgICBwcm9wLCAmb2xkX3ZhbCk7DQo+IC0JCQlyZXQgPSBk
cm1fYXRvbWljX2NoZWNrX3Byb3BfY2hhbmdlcyhyZXQsIG9sZF92YWwsDQo+IHByb3BfdmFsdWUs
IHByb3ApOw0KPiArCQkJaWYgKHJldCkNCj4gKwkJCQlicmVhazsNCj4gDQo+ICAJCQkvKiBmYWls
IGV2ZXJ5dGhpbmcgdGhhdCBpc24ndCBuby1vcCBvciBhIHB1cmUgZmxpcCAqLw0KPiAtCQkJaWYg
KHJldCAmJiBwcm9wICE9IGNvbmZpZy0+cHJvcF9mYl9pZCAmJg0KPiArCQkJaWYgKG9sZF92YWwg
IT0gcHJvcF92YWx1ZSAmJg0KPiArCQkJICAgIHByb3AgIT0gY29uZmlnLT5wcm9wX2ZiX2lkICYm
DQo+ICAJCQkgICAgcHJvcCAhPSBjb25maWctPnByb3BfaW5fZmVuY2VfZmQgJiYNCj4gIAkJCSAg
ICBwcm9wICE9IGNvbmZpZy0+cHJvcF9mYl9kYW1hZ2VfY2xpcHMpIHsNCj4gKwkJCQlkcm1fZGJn
X2F0b21pYyhwcm9wLT5kZXYsDQo+ICsJCQkJCSAgICAgICAiW1BST1A6JWQ6JXNdIE5vIHByb3Ag
Y2FuIGJlDQo+IGNoYW5nZWQgZHVyaW5nIGFzeW5jIGZsaXBcbiIsDQo+ICsJCQkJCSAgICAgICBw
cm9wLT5iYXNlLmlkLCBwcm9wLT5uYW1lKTsNCj4gKwkJCQlyZXQgPSAtRUlOVkFMOw0KPiAgCQkJ
CWJyZWFrOw0KPiAgCQkJfQ0KPiANCj4gQEAgLTEyOTYsMTAgKzEzMDUsMTIgQEAgaW50IGRybV9h
dG9taWNfc2V0X3Byb3BlcnR5KHN0cnVjdA0KPiBkcm1fYXRvbWljX2NvbW1pdCAqc3RhdGUsDQo+
ICAJCQkgKiBkZWNpc2lvbi4gRHJpdmVycyB0aGF0IHdhbnQgdGhpcyBuZWVkIHRvIGp1c3QgZG8N
Cj4gIAkJCSAqIHRoZXNlIGNoZWNrcyB0aGVtc2VsdmVzIHNvbWV3aGVyZS4NCj4gIAkJCSAqLw0K
PiAtCQkJaWYgKHJldCAmJiBwbGFuZS0+dHlwZSAhPSBEUk1fUExBTkVfVFlQRV9QUklNQVJZKQ0K
PiB7DQo+ICsJCQlpZiAob2xkX3ZhbCAhPSBwcm9wX3ZhbHVlICYmIHBsYW5lLT50eXBlICE9DQo+
IERSTV9QTEFORV9UWVBFX1BSSU1BUlkpDQo+ICt7DQo+ICAJCQkJLyogYXNrIHRoZSBkcml2ZXIg
aWYgdGhpcyBub24tcHJpbWFyeSBwbGFuZSBpcw0KPiBzdXBwb3J0ZWQgKi8NCj4gIAkJCQlpZiAo
cGxhbmVfZnVuY3MgJiYgcGxhbmVfZnVuY3MtDQo+ID5hdG9taWNfYnlwYXNzX2NoZWNrKQ0KPiAg
CQkJCQlyZXQgPSBwbGFuZV9mdW5jcy0NCj4gPmF0b21pY19ieXBhc3NfY2hlY2socGxhbmUsIHN0
YXRlLCB0cnVlKTsNCj4gKwkJCQllbHNlDQo+ICsJCQkJCXJldCA9IC1FSU5WQUw7DQo+IA0KPiAg
CQkJCWlmIChyZXQpIHsNCj4gIAkJCQkJZHJtX2RiZ19hdG9taWMocHJvcC0+ZGV2LA0KPiAtLQ0K
PiAyLjU2LjANCg0K
