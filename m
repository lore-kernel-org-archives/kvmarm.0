Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057543;
	b=uMBldE2egLPirOFxMQS1zxNOXGKzcrw3q7bE88D/Nsqw+Yx+BAbTVpMjDJnr68vobFuB
	 wvaGjhRzK1ZM/I2LlvX8Zmpt0qHmTt+gr86ch5L2kisl8xu5+fMJVihWFrU+3m1sjkQJE
	 UhMHerRZ+RRzkpcnezPAa0qC8i05d/GImGc9B55NfUO0mM+5tnHHNf+VFSCssnx61idug
	 SiMdZvKAETX8CgNI7zCjE6J2RAjYU5fFXkc2d201rpwhcxsDWY0wJeFu02d5xT1kaAgJT
	 mOTsKBqXs06wMVL1snDSyrxPgkvB4YDIV9ihiYIO+wlrvTV7OguHVnYqZmxb/mb5lbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057543;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QB8udzuFY2WUPywsnmZ0ymQFqoFSWuKsD7XWwNeITbg=;
	b=bnZ62UGNuapImonrlNsrPKQjaLEUG3uE0YkDX1VyMW7WO/0PnKzTSahgmMdD0XM+hFvr
	 SXi0+yeGVPOb3nPaeFDZPhRYd6K9DLSKQlMwYjVvksfAYi+M/NdzJnmk+otE073N2p7Xn
	 4ZjxlCYgNi6173E5LALrwXeZod7IfaNo2Csg3rVwDhwsCTp5H4D1CVqRRM4iZy+KYKKSM
	 7zsLc9S1qjUqXMrcVUWkNPe4chszUyXsgdcdHuVn64m0mPYtMVjZ1NeLLAMdtMXrC6B/y
	 IzsdyWax1tF8jgM+k78UD3Dzh+r3Gu37vu8fI3WJ4YegV3SD5G5OLwvRRQ+LLnvaKlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gj2iImJK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C47606A325;
	Mon, 30 Nov 2026 16:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gj2iImJK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 588491F00896;
	Mon, 30 Nov 2026 16:52:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057543;
	bh=QB8udzuFY2WUPywsnmZ0ymQFqoFSWuKsD7XWwNeITbg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gj2iImJKRx9LikBtv8fpii/FVN9HovytjSICD8YUBv1OxWsGXQaH61OTw49JKE5Y1
	 m5YMOb0D0499G/fChignVaaezaMqu1ZihZF1bVbpb93DtRsVv63mRAFXqp/L0QU5/u
	 chPhHnqvuKD6Ir2/sWS5hXNT3aWCxFIDv+GRPpxF/MgXH6aSwFZGSlSIO7sFs9BDe0
	 UrMQLFlxycnHlI29nfTOH60xnK+RGKeRT8yduDPykHkOCQARJVjpnawCAKyotZ+Tvb
	 k9DcORdHnk6f1Rl+FC2PVcvNlU75XFiLsVnCN2VJohQr+SBC+A2X5S6fltrcpxXE86
	 tsGnuMleHCj/A==
Date: Mon, 30 Nov 2026 16:52:14 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Leonardo Bras <leo.bras@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Christoffer Dall <christoffer.dall@linaro.org>, Jintack Lim <jintack.lim@linaro.org>, 
	Wei-Lin Chang <weilin.chang@arm.com>, linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Usama Arif <usama.arif@linux.dev>, stable@vger.kernel.org
Subject: Re: [PATCH] KVM: arm64: Top up the mmu memcache on user fault for NV
Message-ID: <aw2plpf6T34llnBK@gremlin>
References: <20261126-fix-nv-cache-topup-v1-1-a22c936872fe@kernel.org>
 <awlwTGHVjoO72YFw@LeoBrasDK>
 <awl76RV-OOU7i0xm@gremlin>
 <aw1mDe8J1w3C6EE2@LeoBrasDK>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw1mDe8J1w3C6EE2@LeoBrasDK>

On Mon, Nov 30, 2026 at 12:03:25PM +0000, Leonardo Bras wrote:
> On Fri, Nov 27, 2026 at 01:09:11PM +0000, Lorenzo Stoakes (ARM) wrote:
> > On Fri, Nov 27, 2026 at 11:58:04AM +0000, Leonardo Bras wrote:
> > > On Thu, Nov 26, 2026 at 05:28:29PM +0000, Lorenzo Stoakes (ARM) wrote:
> > > > The S2 user fault path tops up the MMU memcache (used for page table
> > > > pre-allocation as the point at which page tables are installed may not
> > > > allocate) except when:
> > > >
> > > > * It's a permission fault AND
> > > > * dirty page logging is disabled AND
> > > > * pKVM is disabled
> > > >
> > > > At which point it is assumed no page table will be allocated.
> > > >
> > > > However nested virtualisation adds another edge case - the mapping size of
> > > > a shadow S2 is clamped to that of the guest's own S2. If the guest
> > > > hypervisor replaces a block mapping with a table, a permission fault on the
> > > > shadow block has to be mapped at PAGE_SIZE, which requires a page table to
> > > > collapse the block into.
> > >
> > > Can you please expand on how would that happen?
> > >
> > > IIUC when a guest hypervisor replaces a block mapping with a table, it
> > > calls a tlbi in the range, and L0 will trap and remove the Shadow S2 entry,
> > > then next access shouldn't be a permission but a translation fault.
> > >
> > > What am I missing?
> >
> > That's a great point, actually :)
> >
> > But nothing really enforces that L1 does that for sure, even a bug could produce
> > that, and you really want to avoid the host getting in bother in that case.
> >
> > (The host kernel has to behave properly no matter what guests do).
>
> Oh right, there can be malfunctioning guests :)
>
> >
> > I was able to (get claude to) repro this easily.
> >
> > But actually I think there's another case too, even assuming everything's
> > well-behaved:
> >
> > * vCPU B: Writes to a read-only shadow block -> permission fault, exits
> >   to the host.
> >
> > * vCPU A: Concurrently does its break/TLBI/make on the L1 S2, replacing
> >   the block with writable pages. The TLBI clears the shadow block.
> >
> > * vCPU B: Now handles the fault. It's still a permission fault as far as
> >   the ESR is concerned so we skip the top-up, but the L1 S2 now says
> >   page rather than block, so we go to map a page and have to allocate
> >   page table(s) for it.
> >
> > This needs the mapping size to have changed (otherwise we just try to relax
> > permissions, which doesn't allocate) which can happen when splitting,
> > replacing pages with a THP page, etc.
> >
> > In general I think just topping up regardless is the better route, but for
> > a backport this is the least big change to fix this.
> >
>
> Ok, fair enough.
>
> FWIW:
> Reviewed-by: Leonardo Bras <leo.bras@arm.com>

Thanks! I plan to send a v2 with unconditional topup as per the discussion with
Usama, would you be OK with me propagating the tag to that?

>
> Thanks!
> Leo

--
Cheers, Lorenzo
