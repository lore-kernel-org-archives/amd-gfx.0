Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B9E0606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 03:51:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yl1NvZTt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F24FA10E1DB;
	Tue, 22 Dec 2026 03:51:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7DF4610E179;
 Tue, 22 Dec 2026 03:51:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A025B60D9B;
 Tue, 22 Dec 2026 03:51:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37CC91F000D9;
 Tue, 22 Dec 2026 03:51:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797911481;
 bh=0pmgBc3Hgz5MGJ6E4+vlkkJqlUZ8Cezz9wErJu323jM=;
 h=Date:Cc:Subject:From:To:References:In-Reply-To;
 b=Yl1NvZTt+T7qqNgbv29NtOnYA16RcY4TW1w7XMP1j1lwbtufE0t56e2dgsHln4cQf
 /DOaThehXaTmVNo+fMh52ULzG2l0zUSnA73+oEGKCHpyOH7lcH1+pzOAVwu4k/ZqRF
 LcQLCJ1MXQXtHuHEpvHWc2EtmCuMAqfOE7mqt4uhXQ+cZEEE79tmxWlQCWMQy1qFr1
 l7lrKlTfzJOseZrbK5/5sh8Jj/MQpMvj2VfRoFWlx1Vy+Cp2W6l8bb6Onl9m4J9g91
 ee+jh/edcF658g3qKyTEFboPf60R5ii69WrUGFVVNbbAa6aez9TC2NULEAnmFW7Xiq
 3LeU9HuYrSOsQ==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 22:51:18 -0500
Message-Id: <DNQYFEXO8M19.2BZFQH3VI9R19@kernel.org>
Cc: <amd-gfx@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-mm@kvack.org>, <linux-pci@vger.kernel.org>,
 <linuxppc-dev@lists.ozlabs.org>, <linux-scsi@vger.kernel.org>,
 <liveupdate@lists.linux.dev>, "Alexander Graf" <graf@amazon.com>, "Alex
 Deucher" <alexander.deucher@amd.com>, "Alex Williamson" <alex@shazbot.org>,
 "Bjorn Helgaas" <bhelgaas@google.com>, =?utf-8?q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, "David Airlie" <airlied@gmail.com>, "James E.J.
 Bottomley" <James.Bottomley@HansenPartnership.com>, "Jason Gunthorpe"
 <jgg@nvidia.com>, "Jonathan Corbet" <corbet@lwn.net>, "Josh Hilke"
 <jrhilke@google.com>, "Kenneth Feng" <kenneth.feng@amd.com>, "Lukas Wunner"
 <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, "Mike Rapoport"
 <rppt@kernel.org>, "Oliver O'Halloran" <oohall@gmail.com>, "Pasha Tatashin"
 <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Samiullah Khawaja" <skhawaja@google.com>,
 "Shuah Khan" <skhan@linuxfoundation.org>, "Simona Vetter"
 <simona@ffwll.ch>, "Sourabh Jain" <sourabhjain@linux.ibm.com>, "Vipin
 Sharma" <vipinsh@google.com>
Subject: Re: [PATCH v3 00/20] PCI: Index saved configuration space by offset
From: "Pasha Tatashin" <tatashin@kernel.org>
To: "Pasha Tatashin" <tatashin@kernel.org>, "David Matlack"
 <dmatlack@google.com>
X-Mailer: aerc 0.22.1-11-g2477b438ad1f-dirty
References: <20261215215406.985352-1-dmatlack@google.com>
 <179791132439.2593083.15168874456076528964.b4-review@b4>
In-Reply-To: <179791132439.2593083.15168874456076528964.b4-review@b4>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 21, 2026 at 10:48 PM EST, Pasha Tatashin wrote:
>> This series can be found on GitHub:
>>=20
>>   https://github.com/dmatlack/linux/tree/liveupdate/pci/savedstate/v3
>>=20
>> This series replaces the per-capability save buffers and
>> pci_dev.saved_config_space with a single per-device store of saved
>> configuration space indexed by offset, lays out struct pci_saved_state
>> the same way, and adds helpers for drivers to preserve struct
>> pci_saved_state across a Live Update.
>>=20
>> The main motivation here is Live Update. VFIO snapshots a device's state
>> with pci_store_saved_state() when the device is first opened and
>> restores it with pci_load_and_free_saved_state() when it is last closed.
>> A Live Update can happen in between, so VFIO needs to pass this state to
>> the next kernel.
>>=20
>> This is not safe today because the layout of struct pci_saved_state is
>> defined by the kernel that produced it: which capabilities get a record,
>> how large each record is, and what each word in it means.  Nothing ties
>> a saved value back to the register it came from, so preserving it as is
>> would turn the private layout of every capability save buffer into Live
>> Update ABI [1]. Indexing saved values by configuration space offset
>> makes the layout a property of the hardware rather than of the kernel
>> version, so it can be preserved as a bitmap of saved DWORDs plus their
>> values, and the next kernel can decide per register what to restore.
>>=20
>> [1] https://lore.kernel.org/linux-pci/aukvTvnfyAvahb51@google.com/
>>=20
>> The same change also makes saving and restoring capabilities simpler
>> and more robust:
>>=20
>>   - Capability save buffers were allocated at ten sites (plus one
>>     hand-built by a quirk) across three phases of a device's life, and
>>     four of them (AER, DPC, PTM, TPH) ignored allocation failure, so
>>     nothing in the PCI core reported which capability went unsaved. Now
>>     a device's saved state is allocated at one point during device
>>     setup, and a failure is reported.
>>=20
>>   - Each capability's save and restore routines had to walk the same
>>     registers in the same order through a buffer cursor, and code
>>     elsewhere had to know which entry held which register. Now saving
>>     is a single pass over a bitmap of reserved registers, each restore
>>     routine names its registers by offset, and the common logic lives
>>     in one small helper library (drivers/pci/saved-config.c).
>>=20
>> Outside of the new helper library (about half of which is comments),
>> patches 1-19 remove about 180 lines.
>
> The series looks fine, as agreed it earlier, it should go through PCI=20
> tree, but the live update aspect is OK.

Forgot to add:

Acked-by: Pasha Tatashin <tatashin@kernel.org>=20

--=20
Pasha
