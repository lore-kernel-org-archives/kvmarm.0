Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135450;
	b=CmBN7pAcBkDHw2SjDydY3KwIFKQFZacJ0oCQQ+A2CW+TpZlwNI8SA71Hmu6RdrLr1Gim
	 dTOGx98jiiU1HgLd19891caE2g5QkzCJUcKZlnEunMUFMBADfruVQhF0yDQzq+fdh3iTs
	 lCtEwh5wt6qjSNZtA66QqyxhkSTt4FOYgZO9BxdxjJoGzp6mBV+qRajdsU+nllVB/gveG
	 Cjw8ZnSp+1UnzKTvk8kAa84GhI5+wYDfobsmkJG8HZY9Mz8sAKPIjugDEnN3S4Ftp8RFO
	 DN3ZJUMMKSyxsL9DW3JxRvbV71Kt6qZlvDWU/+wZ8e4rft9s3+uhVjH+IG0l+N0xHvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135450;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=vnfD49j41H4kZEhXaV74CKS8onsJ6EJQheGCgj2jmGA=;
	b=wd+SN8exZEb65pNPUzJQSfoYpHQKt1XbxLnlJdhQmF2PKi8cavC32OcHRPNIyG9A8nEI
	 aHbs5GN8LPixL41DeoXZMLSuDFYJzMBOAtjYXCR7gUbuWZhsGjZpgbIlvJh1zTU7kJDsU
	 90a98uwpbnkrfOuheqIaD2isrAaJZG0zGtBUGjIL6afV1tcoNXj8MTn8XiX108AdOmyX4
	 B4AbfVKCtofIpCGbTQrQiozp4XiL3vcJmZln69V0SMWpZKrIwOi11txISumSNAFNK8f3Y
	 hUn49QTnvotwGGTy9jqOQiNr/SbQwkp1bqLYeJIfGHR3QsrXc/r4IskVtRX/JfI21iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MK4om0NT;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A374C606A320
	for <kvmarm@lists.linux.dev>; Tue,  1 Dec 2026 14:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A374C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MK4om0NT
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 08CD9152B;
	Tue,  1 Dec 2026 06:30:46 -0800 (PST)
Received: from LeoBrasDK.cambridge.arm.com (LeoBrasDK.cambridge.arm.com [10.2.212.21])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E728C3F86F;
	Tue,  1 Dec 2026 06:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796135448; bh=v22feSMb5MUkcAGm5Brq5CNKIPlcoKLNdIFjWeS67RQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=MK4om0NTOywg4fSOldd++tG++VXoB2vSBKgx8wA76YFnsoYSfPrg+Wj52ZcXeiT4E
	 QX5Obznb2tjyFuQZ4wOg1oPHlOQUESIShXHR/TqCjmrjKErukNgixHq1tRHSM4dXya
	 3WjXKBmqRafoeidED93IDyCcDpcoxEc90sQohqZw=
From: Leonardo Bras <leo.bras@arm.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Leonardo Bras <leo.bras@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Christoffer Dall <christoffer.dall@linaro.org>,
	Jintack Lim <jintack.lim@linaro.org>,
	Wei-Lin Chang <weilin.chang@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Usama Arif <usama.arif@linux.dev>,
	stable@vger.kernel.org
Subject: Re: [PATCH] KVM: arm64: Top up the mmu memcache on user fault for NV
Date: Tue,  1 Dec 2026 14:30:29 +0000
Message-ID: <aw7aBZ-WHK6VY0bl@LeoBrasDK>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <aw2plpf6T34llnBK@gremlin>
References: <20261126-fix-nv-cache-topup-v1-1-a22c936872fe@kernel.org> <awlwTGHVjoO72YFw@LeoBrasDK> <awl76RV-OOU7i0xm@gremlin> <aw1mDe8J1w3C6EE2@LeoBrasDK> <aw2plpf6T34llnBK@gremlin>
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
Content-Transfer-Encoding: 8bit

On Mon, Nov 30, 2026 at 04:52:14PM +0000, Lorenzo Stoakes (ARM) wrote:
> On Mon, Nov 30, 2026 at 12:03:25PM +0000, Leonardo Bras wrote:
> > On Fri, Nov 27, 2026 at 01:09:11PM +0000, Lorenzo Stoakes (ARM) wrote:
> > > On Fri, Nov 27, 2026 at 11:58:04AM +0000, Leonardo Bras wrote:
> > > > On Thu, Nov 26, 2026 at 05:28:29PM +0000, Lorenzo Stoakes (ARM) wrote:
> > > > > The S2 user fault path tops up the MMU memcache (used for page table
> > > > > pre-allocation as the point at which page tables are installed may not
> > > > > allocate) except when:
> > > > >
> > > > > * It's a permission fault AND
> > > > > * dirty page logging is disabled AND
> > > > > * pKVM is disabled
> > > > >
> > > > > At which point it is assumed no page table will be allocated.
> > > > >
> > > > > However nested virtualisation adds another edge case - the mapping size of
> > > > > a shadow S2 is clamped to that of the guest's own S2. If the guest
> > > > > hypervisor replaces a block mapping with a table, a permission fault on the
> > > > > shadow block has to be mapped at PAGE_SIZE, which requires a page table to
> > > > > collapse the block into.
> > > >
> > > > Can you please expand on how would that happen?
> > > >
> > > > IIUC when a guest hypervisor replaces a block mapping with a table, it
> > > > calls a tlbi in the range, and L0 will trap and remove the Shadow S2 entry,
> > > > then next access shouldn't be a permission but a translation fault.
> > > >
> > > > What am I missing?
> > >
> > > That's a great point, actually :)
> > >
> > > But nothing really enforces that L1 does that for sure, even a bug could produce
> > > that, and you really want to avoid the host getting in bother in that case.
> > >
> > > (The host kernel has to behave properly no matter what guests do).
> >
> > Oh right, there can be malfunctioning guests :)
> >
> > >
> > > I was able to (get claude to) repro this easily.
> > >
> > > But actually I think there's another case too, even assuming everything's
> > > well-behaved:
> > >
> > > * vCPU B: Writes to a read-only shadow block -> permission fault, exits
> > >   to the host.
> > >
> > > * vCPU A: Concurrently does its break/TLBI/make on the L1 S2, replacing
> > >   the block with writable pages. The TLBI clears the shadow block.
> > >
> > > * vCPU B: Now handles the fault. It's still a permission fault as far as
> > >   the ESR is concerned so we skip the top-up, but the L1 S2 now says
> > >   page rather than block, so we go to map a page and have to allocate
> > >   page table(s) for it.
> > >
> > > This needs the mapping size to have changed (otherwise we just try to relax
> > > permissions, which doesn't allocate) which can happen when splitting,
> > > replacing pages with a THP page, etc.
> > >
> > > In general I think just topping up regardless is the better route, but for
> > > a backport this is the least big change to fix this.
> > >
> >
> > Ok, fair enough.
> >
> > FWIW:
> > Reviewed-by: Leonardo Bras <leo.bras@arm.com>
> 
> Thanks! I plan to send a v2 with unconditional topup as per the discussion with
> Usama, would you be OK with me propagating the tag to that?
> 

Sure, an even better idea, as it simplifies things :)
I suppose it won't negatively impact throughput, but it would be nice to 
see some numbers. (it can be even faster :))

Thanks!
Leo
