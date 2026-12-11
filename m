Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D6F1606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 18:08:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uhYLMEBn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 14E5610E9F0;
	Fri, 11 Dec 2026 18:08:31 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011071.outbound.protection.outlook.com [52.101.52.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A3AD310E3E7;
 Fri, 11 Dec 2026 18:08:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RsjccuryboQruFQk3q77yGmyAXp0lyuxqFMV0v+W+B+sjtBo8os5l2CwCoLsIkBvs2lf9zRACRunKWug6I0G+0hrC0sqgSDJnK15V47TT87c85jpXxJ9Lq8JWAeV1j/JhfcvqZ5k8hB25MvpDH7siREQlfmpgyXTQySIBjXvd7L80zgCwkYOIIK8wowjrrnJUrSzDSEHmEeY0W9RL0RZ9lEm9riA79SW2vxlzHCeP1HtJHteuEal2mWVAvkp175l7E954Xo/Cm3Jd1VmhPEQC0aGVbunOlQBvF7buFX8WL47FgYSEuawUM28rdXc9eV/E4v7Mnvu3gJYw09oo53Odg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4cldvz4etLPg35wPEMrWqbvqb/CEdt8EKUMga97SwNQ=;
 b=E5IKZWZlCoFeiPJY8bc1oXeEuNR93MrsdZ4FdLM3cftZkGdIWnJ/EkBKkMtpBvhFttZqQ2sWB3gOgkpxPV9Yf/ODvn82E2yU+JHHz7bq6YqIqLLF7tqG5CFlfGVyQK3ROxAr9490yv2NKHromX1IZCPkGx9MpQbffZSLSfIoqvWjwzwUaJsHUQ+Tkh6FkO68Zkdw1m1GUCJ+knBE2OJ7q3fKq7QoUKWNbpkaVpRHMR5sV77sdwf7TG8z0FVAb1TFhLC2W2vCId4x8R681b9iMI0Y9fB2JgFc/qnkHKQl5Ath0Ddsz6cWJdgJ4GNZQIcoGCekBCiVDNJboDw4ZuhBBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4cldvz4etLPg35wPEMrWqbvqb/CEdt8EKUMga97SwNQ=;
 b=uhYLMEBns+B/Mf/zuELuhudSbduKFNhZUfW+bs1l5zo907nzJCxblo0pJGnWoxRC6UrQMAUQ/F9w/uoykAaC+4oaXG+eZYkWv35VvhbtT0z+jXqD6AhTqy70hciymlWHxp5oXXK8eXS1tLnBOzNarqhiubZlK45b1odhahiJtb0=
Received: from PH7PR12MB6812.namprd12.prod.outlook.com (2603:10b6:510:1b6::15)
 by PH8PR12MB7255.namprd12.prod.outlook.com (2603:10b6:510:224::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Fri, 11 Dec
 2026 18:08:18 +0000
Received: from PH7PR12MB6812.namprd12.prod.outlook.com
 ([fe80::a6a8:1bde:c3fb:1069]) by PH7PR12MB6812.namprd12.prod.outlook.com
 ([fe80::a6a8:1bde:c3fb:1069%6]) with mapi id 15.21.0688.009; Fri, 11 Dec 2026
 18:08:18 +0000
From: "Deucher, Alexander" <Alexander.Deucher@amd.com>
To: "Liang, Prike" <Prike.Liang@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, "maarten.lankhorst@linux.intel.com"
 <maarten.lankhorst@linux.intel.com>, "mripard@kernel.org"
 <mripard@kernel.org>
CC: "tzimmermann@suse.de" <tzimmermann@suse.de>,
 =?utf-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>, "Li, Sun peng (Leo)"
 <Sunpeng.Li@amd.com>
Subject: RE: [PATCH 1/3] drm/vblank: Stop drm_crtc_wait_one_vblank() when
 vblank is turned off
Thread-Topic: [PATCH 1/3] drm/vblank: Stop drm_crtc_wait_one_vblank() when
 vblank is turned off
Thread-Index: AQHdfYP7FjN5LweW30qEpL5aXcLW5LdXheWAgACztiA=
Date: Fri, 11 Dec 2026 18:08:18 +0000
Message-ID: <PH7PR12MB6812BA09968F36CBCAE04B3DF7532@PH7PR12MB6812.namprd12.prod.outlook.com>
References: <20261126085528.820182-1-Prike.Liang@amd.com>
 <MW4SPRMB002593B24F2A6521EF3F4662FB532@MW4SPRMB0025.namprd12.prod.outlook.com>
In-Reply-To: <MW4SPRMB002593B24F2A6521EF3F4662FB532@MW4SPRMB0025.namprd12.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-Mentions: Prike.Liang@amd.com
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Enabled=True;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SetDate=2026-12-11T18:06:40.0000000Z;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Name=AMD Public
 v26; MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_ContentBits=3;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Method=Privileged
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH7PR12MB6812:EE_|PH8PR12MB7255:EE_
x-ms-office365-filtering-correlation-id: 7666022d-5c95-46e9-2b17-08df57b1bc00
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|4143699003|11063799006|261009223027099003|261009221227099003|38070700021|22082099003|18002099003|56012099006|10067099003|261102130727099003|261026140227099003|261021121427099003|261022115727099003|261022075727099003|261026121527099003|261028144727099003|261022105027099003|261021123027099003|261102123227099003;
x-microsoft-antispam-message-info: vmc26h27zIoxTQsjDBO8AQSQRcD/rVGgyGxRTNiNiGvrmsLoIgNBHHTnabWazz2Kt6OAqKwAJuoDiWA/XrwYdL2VHffKp+L072bvcpPJE0wwZNw6PoU0YjVZJ3ipasClUgCXSljV+hpW+2tYTuqYSRIAqra46gfFDIKg74+gDF03bFfbuLdMB8q8+depFtJUGe2veT4iHfxKuP/JZtEfy+nSJqSpII30N8zFN1fdGBsGCD0Uth270qrccj5whPsRg+fGen3AU3ZuT6o+2wsN76rrWnV5I/qFIdcIIc+gf8EYGzkwHyGuwyu9HMwydDTO7vqHJCzMJ5IRNX1En0zAgpE25a0Ac1XpxVKyTT/p1i7poKK1pAPpBBkHD2uqLTaUxFheWJcQpFVY8QNF1lnOxLS6LYvYjbRDjv0P74dX3RGbf6jTG7BvHzv38BJebGEzhjS3pcZ2abzaYgVRvbS4p3L0adSbwH79Vjo5Sk3pOVfejYGf8LI/NYBU0V/UamfjmHohI6/v/Q/oP+A2YUYeSKvoifRvtK3QHq6uKM8B011kSAh2uNeZX4lO3K5/VEGsrZFP5ThXtqJ+I41OBU44MZIWY51Sx2VD8DzXOgIpi5zMfi56BX0I05s9YXNVQddijSgUZeP9q8fJn5hPI0W2I7gryOl1a36X4jPppwS2LK+pG/t5VbCgg0Xq/qCHqLUU
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6812.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(4143699003)(11063799006)(261009223027099003)(261009221227099003)(38070700021)(22082099003)(18002099003)(56012099006)(10067099003)(261102130727099003)(261026140227099003)(261021121427099003)(261022115727099003)(261022075727099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021123027099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cENzazlhdTdRSnlvWjhKVng3Mm5lL1Z6ejBxc25ybGpTTVZPbzF1UWMvZUkv?=
 =?utf-8?B?Y2wwbnUya2dNUVhzSzV1Q1IwMU9vQW41eVlZU2VKbGNFTUJBRXBneEdvbHhB?=
 =?utf-8?B?bW5ndUllL3lmelo3ZzFwVWF6clJCMXg4ak5ZZmViQnd4SkNPakFqa21hTGRk?=
 =?utf-8?B?UzFkRStwdjNENE1yVUVQemtOZi83YnZaRzdMSTRNYUZ3elFhQUIyTjkxeUpB?=
 =?utf-8?B?b1VXMnk2bjF2N2Z6ZEI3MDJQdTlNWWM5ckpzbWxMQkdKQlh1ajJZVnA3dEFF?=
 =?utf-8?B?bGtwMjNXTkZad2ViaTcxQXdxbUtTb1F5V2hzK21XQ1VmbWI0aGFSaXNJOFlV?=
 =?utf-8?B?TDdvaStaaDE3UEV4L0JnMU9nRlJpNXlSejdQb1hSNnRjNWp2ME54THVYdTV2?=
 =?utf-8?B?cmJUdU5oVUQydnh5dEdzcnFXbFBUYmZ2SFRwdlBucDRSS1dhVGcyNlkzZ2JV?=
 =?utf-8?B?TzRmNE1LYlorSHN2eWw3T3orcDR5UVI3RWRVM3ZzR3RscXhQekE2YWdQRzBy?=
 =?utf-8?B?Z1ppaVdNQitDb0lnOWhydWQyNE85TGR1VnhRODhYOFRCWXg0VVYyQjVRaThM?=
 =?utf-8?B?eklIUlI3R2hiQ2FuY1FCNzdlOWhEdUQ1WVB1K3N2bldPUGZOZ3dTVWlwaXBS?=
 =?utf-8?B?RlBOVlV0YTNIMjJZNU9UcGxBZVQwMWJ3dld5cDY2eW8xQ3NCeWVQNytKY2hW?=
 =?utf-8?B?SjZzdGJDaWVSdWFCUFNHcFZ4a0NqTDZDbjA2cURhSkxsOEQxbUNzczhsMzBw?=
 =?utf-8?B?Q1VpclRiL25TcUJCcWFFczVManF1NjY1N3ZqWitiUkxPN0c4Qm5GQTIvWVIw?=
 =?utf-8?B?L0JIL0V4UjFKTEZGV21OVEdsaDBHWUFMMDFxY1RUd3BLMWVhM1lpTG4wNHhO?=
 =?utf-8?B?a0xGcURIdnJTZ0FGc1dMRGowTmlsaG80bGx0VEcyU1RsUUZuWEpyNlBNRG9Y?=
 =?utf-8?B?MmpRMk9oakJ2eFdxWS9YZE9mZ24wT0U0RjZacTFLTE5yR0ZUZlA1Y2NJMW1x?=
 =?utf-8?B?ME1pQXdjZ1JDY0JxbVpGV3pFdXk5eGFtS2VyWVk5anJyNGhPVGp5TEJmcnNX?=
 =?utf-8?B?RU1rWmgwaGxMYnNvSHBrNVBwald0ZEZyb3NXRXZjQTFGS2loMEVUaW52UHJO?=
 =?utf-8?B?WVRQbjhhVkRxNi9QZkllQlQ4a0JOYzlocithakRRbW1qSkFvVHlEMUdaeVVp?=
 =?utf-8?B?S2VGVmtvQkxCVkRSV2V2TXU3N0tvZENiZXZLR1hvTGEyclNkNSt1TTdsNVlr?=
 =?utf-8?B?czU1K1lwTjJxdGNCSWFlbklWTDlVN0NNUWNjMGJzamRjcm9jN1A2Ti8yR2Zp?=
 =?utf-8?B?UXNhcWhLbjZFN0x1cGIxZ0hMT1pSNitHQ0VTMnVwUTBDTVlLd0U5b0xQQnFn?=
 =?utf-8?B?anE1bURKT3VORzlqaVdrSzd0eWxodEYwMEVyYk96VXNTb1hJWEhpVUxGWHJQ?=
 =?utf-8?B?VGp3bnRQazIyandDUlEwbW11ZzZEM1R2UEJsUWVqM3hBNGZ4dHNLSDJiQnZI?=
 =?utf-8?B?ejgzcE9DOHFNeGtVU3llTXRYdFVCK3VNRWhnd3dsRXFMenF2K0NrS0xkdENN?=
 =?utf-8?B?R1dOQytZMmFHaUFSaUpKbWx2c2t3Um4vZGJNdFpPVU0rWUFSTk1ZMW1BWDdI?=
 =?utf-8?B?YUlqVGUxSHg1dW04cUZHd1JHMTgzVTIvSjl4WlJ1QUErWlVuRlRoZTA5Z0g0?=
 =?utf-8?B?VW1IM0lsUFZiUFljcUFac0JRc2EwMHNZWFU5RFFJTXcwUkxTQWpVQ1pKS3lP?=
 =?utf-8?B?Rmd4T1ZTcEU3aWEzSkhiNitWSXoyZnJFT3MvZ2FnQ0djVWFaM1NnSUhhWmli?=
 =?utf-8?B?RDNmVmRybG44Q3U2S3hWWm0rVll0NGkrK1RjdjU1WHhkU3JTSk14NEw0Tkcr?=
 =?utf-8?B?aVp2dGk1cWJCd2Q3Ylk5NVZkL214UUcxVzBGd0pnK2w2S1hYQ3NpaU42NXBN?=
 =?utf-8?B?cXRlL1R0OEFBKyt0WWFtUjV3RlhmZ3h3ejlvUHZFbmkrcDVyR2JvNUFoWWNZ?=
 =?utf-8?B?b1BtVG1EWG4xSzQ4OFlyc0h6bUhZU3RELy9CaERieXp5a0F2ZC8wS09aUkpV?=
 =?utf-8?B?Rnhzc0FpNkhrQU5ZajRUdW1hbTJpOWVEYXliZk9kaG5aRGVDSDk0K3RYZUUw?=
 =?utf-8?B?eEVuSlB4NkYvdHBjdGtSaEsxVVBzbkk0NWVVWFQ4RGQvMGU5T2U4UDYxUUtR?=
 =?utf-8?B?b3pQTm5SNlRXdzcvS0xJV0dsUkwvNE5uajJPSzREMURmL0VpK1dvTGNYRFZ3?=
 =?utf-8?B?TnQwUDhmZlhJUHNtOHJ6NGVHK2hwdnBsa3pReDU2VGVrdDFLQkhEMVN2RE9Z?=
 =?utf-8?Q?AzQI3v51WrcyIyAn8P?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6812.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7666022d-5c95-46e9-2b17-08df57b1bc00
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 18:08:18.4708 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 719gtCSS4mRuNMeACBwxe8+ENw0x3ENxCaXoZrZXyFLRqbg+1DRGqoDtLj+NjgZoq04v9QFRiyRxRfU6K9WZDw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7255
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

UHVibGljDQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogTGlhbmcsIFBy
aWtlIDxQcmlrZS5MaWFuZ0BhbWQuY29tPg0KPiBTZW50OiBGcmlkYXksIERlY2VtYmVyIDExLCAy
MDI2IDI6MjMgQU0NCj4gVG86IGFtZC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnOyBkcmktZGV2
ZWxAbGlzdHMuZnJlZWRlc2t0b3Aub3JnOw0KPiBtYWFydGVuLmxhbmtob3JzdEBsaW51eC5pbnRl
bC5jb207IG1yaXBhcmRAa2VybmVsLm9yZw0KPiBDYzogdHppbW1lcm1hbm5Ac3VzZS5kZTsgVmls
bGUgU3lyasOkbMOkIDx2aWxsZS5zeXJqYWxhQGxpbnV4LmludGVsLmNvbT47DQo+IHN0YWJsZUB2
Z2VyLmtlcm5lbC5vcmc7IERldWNoZXIsIEFsZXhhbmRlciA8QWxleGFuZGVyLkRldWNoZXJAYW1k
LmNvbT47DQo+IExpLCBTdW4gcGVuZyAoTGVvKSA8U3VucGVuZy5MaUBhbWQuY29tPg0KPiBTdWJq
ZWN0OiBSRTogW1BBVENIIDEvM10gZHJtL3ZibGFuazogU3RvcCBkcm1fY3J0Y193YWl0X29uZV92
YmxhbmsoKSB3aGVuDQo+IHZibGFuayBpcyB0dXJuZWQgb2ZmDQo+DQo+IEFNRCBHZW5lcmFsDQo+
DQo+IEhpIGZvbGtzLA0KPg0KPiBJJ2QgbGlrZSB0byBnZXQgZTg1OGVmNGNjY2U5ICgiZHJtL3Zi
bGFuazogU3RvcCBkcm1fY3J0Y193YWl0X29uZV92YmxhbmsoKQ0KPiB3aGVuIHZibGFuayBpcyB0
dXJuZWQgb2ZmIikgYmFja3BvcnRlZCB0byBsaW51eC03LjMueSBvbmNlIGl0IHJlYWNoZXMgbWFp
bmxpbmUuIEl0DQo+IGZpeGVzIGEgb25lLXNlY29uZCBzdGFsbCBhbmQgYSBzcHVyaW91cyB0aW1l
b3V0IHdhcm5pbmcgdGhhdCBjYW4gb2NjdXIgaWYgdmJsYW5rDQo+IGlzIGRpc2FibGVkIHdoaWxl
IGEgY2FsbGVyIGlzIHdhaXRpbmcuDQo+DQo+IElmIHY3LjQtcmM3IHNoaXBzIHdpdGhvdXQgdGhl
IGZpeCwgY291bGQgeW91IHBsZWFzZSBjaGVycnktcGljayBpdCBpbnRvIGRybS1taXNjLQ0KPiBm
aXhlcyBmb3IgdGhlIGZpbmFsIDcuNCByZWxlYXNlIGFuZCBhZGQgQ2M6IHN0YWJsZUB2Z2VyLmtl
cm5lbC5vcmcgIyB2Ny4zIHRvIHRoZQ0KPiBjaGVycnktcGljayBmb3Igc3RhYmxlIHBpY2t1cD8N
Cg0KQExpYW5nLCBQcmlrZSBJIHRoaW5rIHlvdSBoYXZlIGRybS1taXNjIGFjY2VzcyBub3csIHNv
IHlvdSBjYW4gdXNlIGRpbSB0byBjaGVycnktcGljayBkaXJlY3RseSB0byBkcm0tbWlzYy1maXhl
cyBhbmQgYWRkIHRoZSBzdGFibGUgY2MuDQoNCkFsZXgNCg0KDQo+DQo+IFJlZ2FyZHMsDQo+ICAg
ICAgIFByaWtlDQo+DQo+ID4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gPiBGcm9tOiBM
aWFuZywgUHJpa2UgPFByaWtlLkxpYW5nQGFtZC5jb20+DQo+ID4gU2VudDogVGh1cnNkYXksIE5v
dmVtYmVyIDI2LCAyMDI2IDQ6NTUgUE0NCj4gPiBUbzogYW1kLWdmeEBsaXN0cy5mcmVlZGVza3Rv
cC5vcmc7IGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmcNCj4gPiBDYzogdHppbW1lcm1h
bm5Ac3VzZS5kZTsgTGlhbmcsIFByaWtlIDxQcmlrZS5MaWFuZ0BhbWQuY29tPjsgVmlsbGUNCj4g
PiBTeXJqw6Rsw6QgPHZpbGxlLnN5cmphbGFAbGludXguaW50ZWwuY29tPg0KPiA+IFN1YmplY3Q6
IFtQQVRDSCAxLzNdIGRybS92Ymxhbms6IFN0b3AgZHJtX2NydGNfd2FpdF9vbmVfdmJsYW5rKCkg
d2hlbg0KPiA+IHZibGFuayBpcyB0dXJuZWQgb2ZmDQo+ID4NCj4gPiBkcm1fY3J0Y192Ymxhbmtf
b2ZmKCkgdHVybnMgb2ZmIHRoZSB2YmxhbmsgaW50ZXJydXB0IGV2ZW4gd2hpbGUNCj4gPiBzb21l
b25lIGhvbGRzIGEgdmJsYW5rIHJlZmVyZW5jZSBhbmQgd2FpdHMgZm9yIGEgdmJsYW5rLiBJdCB0
aGVuIHdha2VzIHVwIHRoZQ0KPiB2Ymxhbmsgd2FpdCBxdWV1ZS4NCj4gPiBEUk1fSU9DVExfV0FJ
VF9WQkxBTksgc3RvcHMgd2FpdGluZyBhdCB0aGlzIHBvaW50LCBiZWNhdXNlIGl0cyB3YWl0DQo+
ID4gY29uZGl0aW9uIGFsc28gY2hlY2tzIHdoZXRoZXIgdmJsYW5rIGlzIHN0aWxsIGVuYWJsZWQu
DQo+ID4NCj4gPiBkcm1fY3J0Y193YWl0X29uZV92YmxhbmsoKSBvbmx5IGNoZWNrcyB3aGV0aGVy
IHRoZSB2YmxhbmsgY291bnQgaGFzDQo+IGNoYW5nZWQuDQo+ID4gT25jZSB2YmxhbmsgaXMgb2Zm
LCB0aGUgY291bnQgZG9lc24ndCBjaGFuZ2UsIHNvIHRoZSB3b2tlbiB3YWl0ZXINCj4gPiBzbGVl
cHMgYWdhaW4gdW50aWwgdGhlIHdhaXQgdGltZXMgb3V0IGFmdGVyIG9uZSBzZWNvbmQgYW5kIHdh
cm5zDQo+ID4gInZibGFuayB3YWl0IHRpbWVkIG91dCIuIFRoaXMgaGFwcGVucywgZm9yIGV4YW1w
bGUsIHdoZW4gdGhlIGZiZGV2DQo+ID4gZGFtYWdlIHdvcmtlciBvciBGQklPX1dBSVRGT1JWU1lO
QyB3YWl0cyBmb3IgYSB2Ymxhbmsgd2hpbGUgdGhlIGRyaXZlcg0KPiB0dXJucyB0aGUgQ1JUQyBv
ZmYgZm9yIHN1c3BlbmQgb3IgYSBHUFUgcmVzZXQuDQo+ID4NCj4gPiBNYWtlIGRybV9jcnRjX3dh
aXRfb25lX3ZibGFuaygpIGFsc28gc3RvcCB3YWl0aW5nIHdoZW4gdmJsYW5rIGlzDQo+ID4gdHVy
bmVkIG9mZiwgYW5kIHJldHVybiAtRUlOVkFMIGlmIG5vIHZibGFuayBwYXNzZWQsIHRoZSBzYW1l
IGVycm9yDQo+ID4gdGhhdA0KPiA+IGRybV92YmxhbmtfZ2V0KCkgcmV0dXJucyB3aGVuIHZibGFu
ayBpcyBvZmYuIFRoZSB3YWl0IGNvbmRpdGlvbiBpcw0KPiA+IGNoZWNrZWQgYmVmb3JlIGdvaW5n
IHRvIHNsZWVwLCBzbyB0aGlzIGFsc28gY292ZXJzIHZibGFuayBiZWluZyB0dXJuZWQNCj4gPiBv
ZmYgYmV0d2VlbiBkcm1fdmJsYW5rX2dldCgpIGFuZCB0aGUgd2FpdC4gV2FpdHMgdGhhdCBzZWUg
YSB2Ymxhbmsgb3IgdGltZQ0KPiBvdXQgYmVoYXZlIGFzIGJlZm9yZS4NCj4gPg0KPiA+IFRoZSB0
d28gY2FzZXMgZGlmZmVyIGluIHRoYXQgZHJtX2NydGNfd2FpdF9vbmVfdmJsYW5rKCkgd2FybnMg
InZibGFuayBub3QNCj4gYXZhaWxhYmxlIg0KPiA+IGlmIGRybV92YmxhbmtfZ2V0KCkgZmFpbHMs
IGJ1dCBkb2Vzbid0IHdhcm4gaWYNCj4gPiBkcm1fY3J0Y192Ymxhbmtfb2ZmKCkgZW5kcyB0aGUg
d2FpdC4gVGhhdCBpcyBpbnRlbnRpb25hbDogaXQncyBhDQo+ID4gZmFpbHVyZSB0byBjYWxsIHRo
ZSBmdW5jdGlvbiB3aGlsZSB2YmxhbmsgaXMgb2ZmLCBidXQgYSB3YWl0ZXIsIHN1Y2gNCj4gPiBh
cyB0aGUgZmJkZXYgZGFtYWdlIHdvcmtlciwgY2FuJ3Qga2VlcCB0aGUgQ1JUQyBmcm9tIGJlaW5n
IHR1cm5lZCBvZmYNCj4gPiBtZWFud2hpbGUuIFRoZSBlcnJvciBvbmx5IHRlbGxzIHRoZSBjYWxs
ZXIgdGhhdCBubyBtb3JlIHZibGFua3MgYXJlIGNvbWluZy4NCj4gPg0KPiA+IExpbms6DQo+ID4g
aHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci8yMDI2MTExOTA4MjQyNC41NTQ4NDEtMS1QcmlrZS5M
aWFuZ0BhbWQuY29tDQo+ID4gRml4ZXM6IGU4NDUwZjUxYTRiMyAoImRybS9pcnE6IEltcGxlbWVu
dCBhIGdlbmVyaWMgdmJsYW5rX3dhaXQNCj4gPiBmdW5jdGlvbiIpDQo+ID4gQ2M6IFRob21hcyBa
aW1tZXJtYW5uIDx0emltbWVybWFubkBzdXNlLmRlPg0KPiA+IENjOiBWaWxsZSBTeXJqw6Rsw6Qg
PHZpbGxlLnN5cmphbGFAbGludXguaW50ZWwuY29tPg0KPiA+IEFzc2lzdGVkLWJ5OiBDb3BpbG90
OmNsYXVkZS1vcHVzLTUuNQ0KPiA+IFNpZ25lZC1vZmYtYnk6IFByaWtlIExpYW5nIDxQcmlrZS5M
aWFuZ0BhbWQuY29tPg0KPiA+IFJldmlld2VkLWJ5OiBWaWxsZSBTeXJqw6Rsw6QgPHZpbGxlLnN5
cmphbGFAbGludXguaW50ZWwuY29tPg0KPiA+IC0tLQ0KPiA+ICBkcml2ZXJzL2dwdS9kcm0vZHJt
X3ZibGFuay5jIHwgMTYgKysrKysrKysrKysrKy0tLQ0KPiA+ICAxIGZpbGUgY2hhbmdlZCwgMTMg
aW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkNCj4gPg0KPiA+IGRpZmYgLS1naXQgYS9kcml2
ZXJzL2dwdS9kcm0vZHJtX3ZibGFuay5jDQo+ID4gYi9kcml2ZXJzL2dwdS9kcm0vZHJtX3ZibGFu
ay5jIGluZGV4IGY5MGZiMmQxM2U0Mi4uMDJhYmVkNTMyNGNlIDEwMDY0NA0KPiA+IC0tLSBhL2Ry
aXZlcnMvZ3B1L2RybS9kcm1fdmJsYW5rLmMNCj4gPiArKysgYi9kcml2ZXJzL2dwdS9kcm0vZHJt
X3ZibGFuay5jDQo+ID4gQEAgLTEzMDMsNyArMTMwMyw5IEBAIEVYUE9SVF9TWU1CT0woZHJtX2Ny
dGNfdmJsYW5rX3B1dCk7DQo+ID4gICAqDQo+ID4gICAqIFRoaXMgd2FpdHMgZm9yIG9uZSB2Ymxh
bmsgdG8gcGFzcyBvbiBAY3J0YywgdXNpbmcgdGhlIGlycSBkcml2ZXIgaW50ZXJmYWNlcy4NCj4g
PiAgICogSXQgaXMgYSBmYWlsdXJlIHRvIGNhbGwgdGhpcyB3aGVuIHRoZSB2YmxhbmsgaXJxIGZv
ciBAY3J0YyBpcyBkaXNhYmxlZCwgZS5nLg0KPiA+IC0gKiBkdWUgdG8gbGFjayBvZiBkcml2ZXIg
c3VwcG9ydCBvciBiZWNhdXNlIHRoZSBjcnRjIGlzIG9mZi4NCj4gPiArICogZHVlIHRvIGxhY2sg
b2YgZHJpdmVyIHN1cHBvcnQgb3IgYmVjYXVzZSB0aGUgY3J0YyBpcyBvZmYuIFRoZSB3YWl0DQo+
ID4gKyB0ZXJtaW5hdGVzDQo+ID4gKyAqIGVhcmx5IHdpdGggYW4gZXJyb3IgaWYgZHJtX2NydGNf
dmJsYW5rX29mZigpIGRpc2FibGVzIHRoZSB2YmxhbmsNCj4gPiArIGlycSBiZWZvcmUNCj4gPiAr
ICogYSB2YmxhbmsgcGFzc2VzLg0KPiA+ICAgKg0KPiA+ICAgKiBSZXR1cm5zOiAwIG9uIHN1Y2Nl
c3MsIG5lZ2F0aXZlIGVycm9yIG9uIGZhaWx1cmVzLg0KPiA+ICAgKi8NCj4gPiBAQCAtMTMyMywx
NCArMTMyNSwyMiBAQCBpbnQgZHJtX2NydGNfd2FpdF9vbmVfdmJsYW5rKHN0cnVjdCBkcm1fY3J0
Yw0KPiAqY3J0YykNCj4gPiAgICAgICBsYXN0ID0gZHJtX3ZibGFua19jb3VudChkZXYsIHBpcGUp
Ow0KPiA+DQo+ID4gICAgICAgcmV0ID0gd2FpdF9ldmVudF90aW1lb3V0KHZibGFuay0+cXVldWUs
DQo+ID4gLSAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGxhc3QgIT0gZHJtX3ZibGFua19j
b3VudChkZXYsIHBpcGUpLA0KPiA+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBsYXN0
ICE9IGRybV92YmxhbmtfY291bnQoZGV2LCBwaXBlKSB8fA0KPiA+ICsgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAhUkVBRF9PTkNFKHZibGFuay0+ZW5hYmxlZCksDQo+ID4gICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIG1zZWNzX3RvX2ppZmZpZXMoMTAwMCkpOw0KPiA+DQo+ID4g
ICAgICAgZHJtX1dBUk4oZGV2LCByZXQgPT0gMCwgInZibGFuayB3YWl0IHRpbWVkIG91dCBvbiBj
cnRjICVpXG4iLA0KPiA+IHBpcGUpOw0KPiA+DQo+ID4gKyAgICAgaWYgKCFyZXQpDQo+ID4gKyAg
ICAgICAgICAgICByZXQgPSAtRVRJTUVET1VUOw0KPiA+ICsgICAgIGVsc2UgaWYgKGxhc3QgPT0g
ZHJtX3ZibGFua19jb3VudChkZXYsIHBpcGUpKQ0KPiA+ICsgICAgICAgICAgICAgcmV0ID0gLUVJ
TlZBTDsgLyogZHJtX2NydGNfdmJsYW5rX29mZigpIGVuZGVkIHRoZSB3YWl0ICovDQo+ID4gKyAg
ICAgZWxzZQ0KPiA+ICsgICAgICAgICAgICAgcmV0ID0gMDsNCj4gPiArDQo+ID4gICAgICAgZHJt
X3ZibGFua19wdXQoZGV2LCBwaXBlKTsNCj4gPg0KPiA+IC0gICAgIHJldHVybiByZXQgPyAwIDog
LUVUSU1FRE9VVDsNCj4gPiArICAgICByZXR1cm4gcmV0Ow0KPiA+ICB9DQo+ID4gIEVYUE9SVF9T
WU1CT0woZHJtX2NydGNfd2FpdF9vbmVfdmJsYW5rKTsNCj4gPg0KPiA+IC0tDQo+ID4gMi4zNC4x
DQo+DQoNCg==
