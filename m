Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 182F1606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 13:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=beerstra.org header.i=@beerstra.org header.a=rsa-sha256 header.s=mail header.b=ycH+YUVj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E1362112AFA;
	Thu, 10 Dec 2026 13:59:42 +0000 (UTC)
Received: from mail.beerstra.org (mail.beerstra.org [217.148.134.188])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BA3D010ECB5
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 22:08:22 +0000 (UTC)
Content-Type: text/plain;
	charset=us-ascii
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=beerstra.org;
 s=mail; t=1796854100;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=JvcnOMc442CSEG+JkWtUOLUlLCja6mJwMoRGukPJuUs=;
 b=ycH+YUVjdzO+xeoSUZIeHuDrK3Dhh0ICKkMdQDBofHGQl/t7g6dpupi2mFkztEFZ83J8S7
 V+gOIdy+aEW5g219oKePmOFIP7qI6ThJJJqH7uBgkNYCVvu1Iat5dKulGC5utVf9woRpnz
 KlYzHL4VYuf4+mKiJJpT1MRGT4bH5AatZEoKxgQZFLOzecAS1knI7uBPdpj/d9+L/8ySVb
 4U/641QfASR4T8NY6CaY9P4Ec4Qh6nO4kn2xYX1J8dayB92R1ngdZ3YhefegVf0TjVQhRu
 yMjXIMaDlJIvtnV3jBHoXhVMkn7Jm5SNsUNzKjUDScP4z8QP/m+8Tp8mLcOZ/g==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [REGRESSION] Suspected amdgpu graphics regression on Ryzen 9
 7950X since 6.18.58
From: Jeroen Beerstra <jeroen@beerstra.org>
In-Reply-To: <2026-12-08-1-daily-reply-0024@kernel.org>
Date: Wed, 9 Dec 2026 23:08:09 +0100
Cc: Thorsten Leemhuis <regressions@leemhuis.info>,
 amd-gfx@lists.freedesktop.org, stable@vger.kernel.org,
 regressions@lists.linux.dev, linux-xfs@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
Message-Id: <40B5B6E2-BB1C-421E-BC33-E5D9BC4922D5@beerstra.org>
References: <47B92250-6DD8-43ED-9822-DC5F514189A7@beerstra.org>
 <2026-12-08-1-daily-reply-0024@kernel.org>
To: Sasha Levin <sashal@kernel.org>
X-Mailman-Approved-At: Thu, 10 Dec 2026 13:59:41 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Op 8 dec 2026, om 18:01 heeft Sasha Levin <sashal@kernel.org> het =
volgende geschreven:
>=20
>>> hmmm, a xfs commits is a bit odd, but definitely possible. Just to =
be
>>> sure: could you first verify if latest 6.18.y is still affected and =
if
>>> reverting that commits there fixes the problem
>=20
> A note on the bisect result:
> 4b963fddf470 ("xfs: factor out xfs_attr3_leaf_init")
> only adds a function and its prototype, and nothing calls it at that
> point, so a kernel built at that step behaves like its parent. The
> first caller is the next commit,
> 7ea3850b9ce0 ("xfs: close crash window in attr dabtree inactivation").
>=20
> So the bisect most likely went wrong at a step where the lockup didn't
> show up reliably. Could you test the parent of
> 4b963fddf470 ("xfs: factor out xfs_attr3_leaf_init")
> and
> 7ea3850b9ce0 ("xfs: close crash window in attr dabtree inactivation")
> several times each? If the lockup follows the second one, please add
> linux-xfs to Cc.
>=20
> --=20
> Thanks,
> Sasha

Ofcourse: 6.18.67 (latest) seems stable, it boots, its reboots and it =
runs the Windows 11 VM and can halt it and start it again.
I could say: problem solved but that sounds a bit as the easy way out :)

Pretty sure 4b963fddf470 was the last one I booted and marked as bad, =
7ea3850b9ce0 does has the problem (system locks up completely at the =
moment gdm should exit). This time I attached a netconsole to capture =
kernel messages, which probably confirms it is xfs related:

[  523.972409] XFS: Assertion failed: new_size <=3D XFS_ISIZE(ip), file: =
fs/xfs/xfs_inode.c, line: 1051
[  523.972499] kernel BUG at fs/xfs/xfs_message.c:102!
[  523.972511] Oops: invalid opcode: 0000 [#1] SMP NOPTI
[  523.972518] CPU: 26 UID: 0 PID: 176 Comm: kworker/26:0 Kdump: loaded =
Tainted: P           O        =
6.18.57-2.bisect.g7ea3850b9ce0.el9_9.beerstra.x86_64 #1 =
PREEMPT(voluntary)=20
[  523.972526] Tainted: [P]=3DPROPRIETARY_MODULE, [O]=3DOOT_MODULE
[  523.972530] Hardware name: ASUS System Product Name/ProArt =
X870E-CREATOR WIFI, BIOS 2503 09/18/2026
[  523.972534] Workqueue: xfs-inodegc/dm-2 xfs_inodegc_worker [xfs]
[  523.972699] RIP: 0010:assfail+0x34/0x40 [xfs]
[  523.972783] Code: c9 48 c7 c2 60 a3 82 c2 48 89 f1 48 89 fe 48 c7 c7 =
5d 9d 81 c2 e8 7c fd ff ff 80 3d 4d c8 dc fe 00 75 07 0f 0b e9 57 c4 43 =
ca <0f> 0b 66 2e 0f 1f 84 00 00 00 00 00 90 90 90 90 90 90 90 90 90 90
[  523.972788] RSP: 0018:ffffcbae807f3d50 EFLAGS: 00010202
[  523.972794] RAX: 0000000000000000 RBX: 0000000000000001 RCX: =
000000007fffffff
[  523.972801] RDX: 0000000000000000 RSI: 0000000000000000 RDI: =
ffffffffc2819d5d
[  523.972802] RBP: ffff8a4d62e22400 R08: 0000000000000000 R09: =
000000000000000a
[  523.972804] R10: 000000000000000a R11: f000000000000000 R12: =
0000000000000000
[  523.972812] R13: 0000000000001000 R14: ffffcbae807f3db0 R15: =
0000000004208060
[  523.972815] FS:  0000000000000000(0000) GS:ffff8a6a6e0b6000(0000) =
knlGS:0000000000000000
[  523.972819] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[  523.972822] CR2: 00007f89940899f0 CR3: 000000023d5b0000 CR4: =
0000000000750ef0
[  523.972826] PKRU: 55555554
[  523.972828] Call Trace:
[  523.972836]  <TASK>
[  523.972841]  xfs_itruncate_extents_flags+0x28b/0x410 [xfs]
[  523.972919]  xfs_attr_inactive+0x1e2/0x2b0 [xfs]
[  523.972996]  xfs_inactive+0x3a3/0x410 [xfs]
[  523.973076]  xfs_inodegc_worker+0xb9/0x190 [xfs]
[  523.973165]  process_one_work+0x19d/0x3d0
[  523.973175]  worker_thread+0x196/0x300
[  523.973180]  ? __pfx_worker_thread+0x10/0x10
[  523.973185]  kthread+0x10a/0x200
[  523.973190]  ? __pfx_kthread+0x10/0x10
[  523.973194]  ? __pfx_kthread+0x10/0x10
[  523.973199]  ret_from_fork+0x139/0x1a0
[  523.973207]  ? __pfx_kthread+0x10/0x10
[  523.973211]  ret_from_fork_asm+0x1a/0x30
[  523.973221]  </TASK>
[  523.973224] Modules linked in: netconsole nft_queue uinput =
nfnetlink_queue rfcomm snd_seq_dummy snd_hrtimer xt_nat vhost_net vhost =
vhost_iotlb tap xt_addrtype xt_mark ip6t_REJECT xt_comment xt_CHECKSUM =
veth xt_MASQUERADE xt_conntrack ipt_REJECT rpcrdma rdma_cm iw_cm ib_cm =
ib_core xt_NFQUEUE nft_compat overlay tun bridge stp llc nf_nat_tftp =
nf_conntrack_tftp nft_masq nf_conntrack_netbios_ns =
nf_conntrack_broadcast nft_fib_inet nft_fib_ipv4 nft_fib_ipv6 nft_fib =
nft_reject_inet nf_reject_ipv4 nf_reject_ipv6 nft_reject nft_ct =
nft_chain_nat nf_nat nf_conntrack nf_defrag_ipv6 nf_defrag_ipv4 =
nf_tables nfnetlink qrtr bnep binfmt_misc vfat fat snd_hda_codec_alc882 =
snd_hda_codec_realtek_lib essiv snd_hda_codec_generic =
snd_hda_codec_atihdmi dm_crypt snd_hda_codec_hdmi snd_hda_intel amd_atl =
intel_rapl_msr snd_hda_codec intel_rapl_common snd_hda_core btusb =
edac_mce_amd snd_intel_dspcfg snd_intel_sdw_acpi btrtl nouveau snd_hwdep =
btintel snd_seq btbcm snd_seq_device btmtk kvm_amd eeepc_wmi i2c_piix4 =
asus_wmi snd_pcm bluetooth kvm
[  523.973326]  snd_timer sparse_keymap mxm_wmi asus_ec_sensors snd =
i2c_smbus cp210x pcspkr wmi_bmof rfkill k10temp drm_gpuvm rapl soundcore =
joydev i2c_designware_platform gpio_amdpt i2c_designware_core =
gpio_generic nfsd auth_rpcgss nfs_acl lockd grace sunrpc xfs amdgpu =
drm_buddy crc16 amdxcp i2c_algo_bit drm_client_lib drm_ttm_helper ttm =
drm_exec drm_panel_backlight_quirks gpu_sched drm_suballoc_helper sr_mod =
sd_mod drm_display_helper cdrom sg drm_kms_helper hid_logitech_hidpp =
hid_logitech_dj ahci drm atlantic libahci nvme video ghash_clmulni_intel =
ccp libata cec sp5100_tco igc nvme_core macsec wmi zfs(PO) dm_vdo =
dm_bufio lz4_compress dm_mod spl(O) vfio_pci vfio_pci_core irqbypass =
vfio_iommu_type1 vfio iommufd ip_tables wireguard libcurve25519 =
ip6_udp_tunnel udp_tunnel ip6_tables nct6775 nct6775_core hwmon_vid =
i2c_dev fuse binder_linux(O)

Kind regards,

Jeroen Beerstra



