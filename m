Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315284;
	b=2HYzlX9yHM+6df6/oSKzsCybtKJAUqaeMGXndCouITso1o85mMELRxS8J2nt8LDavjyq
	 efWjEiQCc9IjdqLtcCc0TZnwxGdB4vwaWfoa7ahl0u7RmZk+ou2mkpcjtcecyHgqDI2nX
	 B5h32kG3iVijlArLk1ZsEfxmlLnDPAE9VkgfRtzUYqIWbXGWmnhIZzCoWFqUGNm2pEqD8
	 HqPbj/vizu9MecjKJTZt0mSzXuoauOjeHjkTY5B6ieR2o3TjEc3kBm7Mj3fUlIKt5Su6L
	 4lTAJUNbNRYtR+H/eJh2UXDIpiogVEeexZRmh5rFsERDFLBRvIp70rDkx1B2abPFIqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Mf5sb9DrYGMjjp93azl4ZvtoT5kbkBt34XHlL1kWShw=;
	b=dBM4COY8vT7J87A1dltW5FZRvVnlvxGds3sg/6LMtjoGX4DR7Xy2U5VjUEKUs4nXEeFT
	 rk5DqUNja/ERUdD6rUWPOjuu/tjnBpJk5yVXNAEQ9AxKXN7xUYJyKhWzB2qHPVih/4trF
	 ZB9rzzBq6t9fdC6yGVSHSGa9kjuueT+rQUBaeMnAebjHl7hO8vJLKXPSn3OOGKEjAnl3x
	 IGxiwjo7GixrR0+rFBQt2eDVBavlnA09v98+EnOs+50hQi67sZQ+FU0vebsN66glGm+4p
	 d3VgCR3aArDp/6uQk7M0/7USYDOdzqkg6hqfZCLG9oE4E4zKH7BabIUblYmj33YVXeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crusoe.ai;
	spf=pass smtp.mailfrom=crusoe.ai;
	dkim=pass header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=gasXXjer;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D712C606A31F
	for <kvmarm@lists.linux.dev>; Tue, 15 Dec 2026 06:14:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D712C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=crusoe.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crusoe.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=gasXXjer
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so245722b3a.1
        for <kvmarm@lists.linux.dev>; Mon, 14 Dec 2026 22:14:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=crusoe.ai; s=google; t=1797315283; x=1797920083; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mf5sb9DrYGMjjp93azl4ZvtoT5kbkBt34XHlL1kWShw=;
        b=gasXXjerY7SSG31qNuSElMYNWWin3Q41UTZ8DvpM1xJ3uCNMuW5JrZtuXv0CcIJQJQ
         F/ivn6FaEI2QZDh/a12oszLsMhPOTtGIJqthoxZeUlYYNMNvzlFrSiVXwXUYdB+bX+fB
         tcDoUDeZZXlJzwgOepPpx3qY3uhwhzo9uxlG+d8Mbin2dus5nuNPQgMK2qnua6fQ1H4x
         AXYPJ1jNCrPl6xQtypPsvQNNZk5RUAot52ugh2xw8v2GdSxJkw8FeNJwuMferMEBM4dm
         3JOVs8yTzwfNSSBfK5/MpZpMIx6czDsatERFoVUmbmwSuwLMlBc+WSF1Bc1kOBny5oEp
         oEFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315283; x=1797920083;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mf5sb9DrYGMjjp93azl4ZvtoT5kbkBt34XHlL1kWShw=;
        b=kgmTftrVJwioabzZz2wttjBUQJZ5ps/00A4epDVXsuqh8qYZuFinww/LDPgu0RxAPr
         fxA+Y3Sv+gHfygGU5a1t+4svkT0zNM2EQGg3uP2mc/wfpsaY7yBTNxwyRdS0jmtXQv2U
         xwVR5RRUKCXClMtksxqGOJs4watuRDRe4Kr+qJ9Xa54Cm7dGI0N531aLOAGVUC5lDvfe
         fnhV+zrWketFqlM5xyBWl3hOvoXeBve6GidOaQpOiPjP3lLvmxUU4s6P2TGFj0Y2sVLD
         YkTuBO8XqGSdbe9iSTkrhgj0tebMEArTS2lfLbrolqgpMRTW3npjOG3gT4nsNExqJKt9
         MOZw==
X-Forwarded-Encrypted: i=1; AL+hErHuIZQGc2TbaYG8FgraA4Atfpwi2NfWyqX7Oflj8x3Uu2D7pF7zdxNSbu2hR6OoQlJYonHxeNY=@lists.linux.dev
X-Gm-Message-State: AB4q+uGCm7/n7opg3c3GoD5qKlLL2C2D2xwYH+LEyHnne37EqqEdBLcF
	7vbhD51h6o0LI7GdG9mEPmvh1bK6J+UfFSFEEp57S/d2VjEmaytOrjJSuO0vVn6IakE=
X-Gm-Gg: AZFdTZfGIm95OtAlJqOdfKrl5B19dNZUqiExwfSxuH0221uIeImvu17sz0DP/q2z4Kt
	fkd5eGcCjIUmfdasRkUlBu8jPGRAVLfZmMKo3n6b1EAiKdEWOPiTIYspbZ0J1WweTeiqfQcA2An
	8312XjXiT1hKsi2oDg6T9dhxWMsqLl9Vm8P4s8mD+B+Oj8iMRUXC50Z77mOaSOqXgteraBDeY1E
	+P0XZKCNM/2LMBgmRvCsYgCp+aFfwGw7pbHEDF5fUUUjCFEIFgkYfZ38+GmRnw26WWNBIACWcCc
	a1EWWIykHZLeDKQiy1OP45kMq0A7+EXBJ6CLJyl5Gxp0YKp/I9kwWUCvaJVDBnJ0ULGGeK/jVId
	W0CjZ+YGwUYn0J0EBxjgZWDYf/x8wwBrrfJun/NYka0rRi5qLzD5TrtvNfZ4Y9ah2RPLT4/ehoa
	pkDnnb+uH0QbXoz6j8M+GqApnrhmcnBGultLd9KoZyYf2rOzLEX7eAhMVP6iqQiL9TLrtvez6QT
	WZ+IZtyAEE26JWhqIFoVWj/NHZnAijWGklxwNTmU9LOXbhliN0NlH6OUV93dph28hpWwP3Gn3ae
	wAnN4DkfGBaKHfCWeBZCxBol4Fw8Qypjhc+Ad9125IGuQqTencmVdtHYxEc65ePBQbsSKRu+Ogj
	IPp0ljfkVMdPxLgWm6cG+4K/fELs=
X-Received: by 2002:a05:6a00:182a:b0:8e0:91dc:9944 with SMTP id d2e1a72fcca58-8e9ea5d81bcmr6524119b3a.25.1797315282996;
        Mon, 14 Dec 2026 22:14:42 -0800 (PST)
Received: from MBP-Saravanan-D.civet-hops.ts.net ([2405:201:e012:b159:a1:2265:a312:b8e3])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703a0esm827891b3a.17.2026.12.14.22.14.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 22:14:42 -0800 (PST)
From: Saravanan D <saravanand@crusoe.ai>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	kvmarm@lists.linux.dev,
	liveupdate@lists.linux.dev,
	Ackerley Tng <ackerleytng@google.com>,
	Alexander Graf <graf@amazon.com>,
	Anthony Yznaga <anthony.yznaga@oracle.com>,
	Baolu Lu <baolu.lu@linux.intel.com>,
	Chenghao Duan <duanchenghao@kylinos.cn>,
	Chris Down <chris@chrisdown.name>,
	Daniel Kiper <daniel.kiper@oracle.com>,
	David Hildenbrand <david@kernel.org>,
	David Matlack <dmatlack@google.com>,
	David Woodhouse <dwmw2@infradead.org>,
	James Gowans <jgowans@amazon.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jork Loeser <jloeser@linux.microsoft.com>,
	Luca Boccassi <luca.boccassi@gmail.com>,
	Maximillian Heyne <mheyne@amazon.de>,
	Mike Rapoport <rppt@kernel.org>,
	Pankaj Gupta <pankaj.gupta.linux@gmail.com>,
	Pranjal Shrivastava <praan@google.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Praveen Kumar <kpraveen.lkml@gmail.com>,
	Sagi Shahar <sagis@google.com>,
	Samiullah Khawaja <skhawaja@google.com>,
	Sourabh Jain <sourabhjain@linux.ibm.com>,
	Tarun Sahu <tarunsahu@google.com>,
	Tycho Andersen <Tycho.Andersen@amd.com>,
	Vipin Sharma <vipinsh@google.com>,
	Vishal Annapurve <vannapurve@google.com>,
	Zhu Yanjun <yanjun.zhu@linux.dev>,
	Alex Williamson <alex@shazbot.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	David Rientjes <rientjes@google.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Ingo Molnar <mingo@redhat.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Kevin Tian <kevin.tian@intel.com>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Paul Turner <pjt@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Sean Christopherson <seanjc@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	x86@kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Chao Gao <chao.gao@intel.com>,
	Dan Williams <djbw@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	James Morse <james.morse@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Will Deacon <will@kernel.org>
Subject: Re: [RFC v2] OrphanVM: The Caretaker approach for Live Update
Date: Mon, 14 Dec 2026 22:14:11 -0800
Message-ID: <20261215061416.27322-1-saravanand@crusoe.ai>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207040844.3940737-1-tatashin@kernel.org>
References: <20261207040844.3940737-1-tatashin@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Pasha,

Thanks for writing this up. I raised this on Dec 14,2026 Hypervisor Live
Update call and I am following up here so the questions are on the list
with the relevant parts of the RFC next to it.

On Sun, Dec 06, 2026 at 11:08:43PM -0500, Pasha Tatashin wrote:
> Management Gap: the interval in which the host has no functioning
> control plane: from MO1 starting kexec until MO2 is ready to take the
> VMs back. With LC1..LCn, the VMs keep running through it.

[...]

> The invariant keeps the rest of the design simple. Device, IOMMU and
> interrupt-remapping state have exactly one owner chain, MO1 -> KHO ->
> MO2, and LC is not on it.

[...]

> LC services the data plane. It cannot perform control-plane hardware
> accesses: PCI config-space writes, FLR or reset, MSI-X vector
> reconfiguration, host-backed storage or network I/O, and host-managed
> guest memory allocation (page faults on unpopulated or overcommitted
> memory).

The three cases that follow this paragraph are all requests that the
guest or the VMM starts, and each one is either deferred, absorbed by a
guest retry or blocks a vCPU until MO2 is back.

I could not find the case where the device itself asks the host for
service while the guest runs. An SR-IOV virtual function is the example
I have in mind, and mlx5 is where we have seen it.

We pass ConnectX-7 InfiniBand VFs to guests with vfio-pci. The RDMA data
path of such a VF needs nothing from the host, which fits the LC model
well. The RDMA control path is different. When a guest creates a queue
pair or a completion queue, or registers a memory region, the guest's
mlx5 driver sends CREATE_QP, CREATE_CQ or CREATE_MKEY on the VF's own
command queue. The VMM does not trap any of this. Because the on-chip
SRAM is very small, the firmware then needs somewhere to store the new
context, and it stores it in host memory. When the pages it already
holds run low, it raises a PAGE_REQUEST event on the PF's event queue
that names the VF's function id and a page count. The PF driver in the
host answers by allocating those pages from host memory and giving them
to the firmware.

This is the steady path for a running guest and not something that only
happens when the VF is enabled. We have traced it from guest verbs down
to the host page allocations, and on our hosts the firmware pages held
for VFs grow with the RDMA objects the guests create. A large memory
registration alone can ask for many thousands of pages.

During the Management Gap the PF has no driver. MO1 has started kexec
and MO2 has not probed the PF yet, and the LC cannot stand in because
it has no PCI subsystem and is not on the owner chain. So a guest that
registers memory or opens a connection in that window causes a page
request that nobody answers. The mechanisms in Section 4.5 do not seem
to apply either, because the request never passes through the VMM. It
goes from the guest driver to the firmware and from the firmware to
the PF.

> MO1 keeps only its housekeeping CPU(s) and executes kexec into MO2 while
> LC1..LCn keep running their VMs. MO2 boots as it would boot normally
> during live update, skips preserved pCPUs in smp_init(), initializes
> host devices, and adopts the preserved PCI/VFIO/IOMMU/IRTE state without
> resetting active pass-through devices. The duration of this phase does
> not affect guest execution; it only bounds how long the control-plane
> limits of Section 4.5 apply.

For a VF this is where I am unsure. The guest's mlx5 driver is waiting
on a firmware command that cannot complete until the PF driver gives
pages, so the length of the gap does reach the guest, through the
command timeout in the guest driver. I do not know what the firmware
does with a page request that stays unanswered, and that may be a
question for the mlx5 maintainers.

1. Is a device initiated request to a host PF driver meant to be a
   fourth case in Section 4.5? If so, is the expectation that the
   device holds the request and MO2's PF driver picks it up after it
   adopts the PF ?

2. Does the design expect the PF driver to prepare before MO1 starts
   kexec, for example by giving the firmware enough pages for its VFs
   ahead of time, and would that be a new step for PF drivers in the
   freeze path ?

3. Is there a bound on the Management Gap that a PF driver or a guest
   VF driver can rely on?

4. Or is the expectation that an RDMA guest gets the PF itself, so the
   guest's own driver gives the firmware its pages and nothing is
   needed from a host driver during the gap ? That would take the PF
   away from the host, and we use the PF today to limit the firmware
   pages each VF can consume.

>  | T3.7 | VFIO live-device preservation and BAR dma-buf preservation     |
>  |      |   Keep bus mastering and DMA active without reset at freeze;   |
>  |      |   preserve PCI config state, resizable BARs, SR-IOV PF/VF and  |
>  |      |   iommufd domains (ATS, PASID); VFIO BAR dma-buf handler for   |
>  |      |   P2P and LC exposure                                          |

I read this, and item 5 of David's PCI roadmap [1], as preserving the
PF's SR-IOV configuration from MO1 to MO2 so the VFs are not torn down.
The November 30 notes [2] also mention NVIDIA looking at live update in
mlx5_core. All of that is about carrying state across the kexec. My
question is about the time in between, which a plain live update does
not have to think about because the guest is paused for it.

For us this decides whether the caretaker can run RDMA guests through
the gap or whether those VMs have to stay paused.

Thanks,
Saravanan D.

[1] https://lore.kernel.org/all/20261001232133.560284-1-dmatlack@google.com/
[2] https://lore.kernel.org/all/20261211040528.193294-1-tatashin@kernel.org/
