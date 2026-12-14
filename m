Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264375;
	b=Iz/r4pcjMXY/RtupAt3/ZgEM6IpE9dCQ3WD6zx2mFiCSfOruBlSJ72X+5si7GEGnSGiE
	 8Dz3X2jAM+Hu4sAy5MjNfNfgs9g5/uMBXLzPEmtfmncv5jT6k0bZ7ubtHC1xBZPpfqfrd
	 XWW5BZp6CKQExKMJ2F44OaKruqAdNyWcL7hpqyLQUd3mUxYyQrwQS21zYp1jDlzhuzhdr
	 TpF+QeHgvAAj4N0zYAnr2uetJUWeTPaQksWaHnwB6IkM1u4oCmDHD7sppIQ8N3W963ERh
	 HRLEs2iqxk2J44IZy3Y1znDTKV/BSHC13u82tZGidIQUoUqZZ8Z81q64wT4geMDrZWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264375;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aq4r53o/bwBjaHTy/0e3DMT7KpEJPc5v7I4M4O+Yzdo=;
	b=Wr6YbwpqIQH8ygH8/52oIVZIKm78/BCk0MT1WdNVA28M+GXWrRZeR1lpdodQQ79YBERV
	 ecxTRoXfMTI+KRmZZD9olwydFP1+bIPtRiQiRxIMb7JC/f2RWW0YSZSQjCjXlaUIJKAcV
	 lGjmGERerTPpfw88VuV4raM3zvA0gZlwcsTH0dNjhVVFjAHzIUWA7Un9j0m8ykZMxyYsg
	 TTGSV2REvwGrg10yPXB7fRq4E+Sb7kcp5bEL1v1uzfkaa+FW5hFdScfjxK4eO2UiQB6gT
	 dS3zIAIT3K2+YtDm2iLfnXhkO3HvrdYKJmDKuQOwSz3cIxPWCZaU03v/8Lnp+y4M7+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=crUf31kF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B075C606A327;
	Mon, 14 Dec 2026 16:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=crUf31kF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC7F61F01564;
	Mon, 14 Dec 2026 16:06:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797264375;
	bh=aq4r53o/bwBjaHTy/0e3DMT7KpEJPc5v7I4M4O+Yzdo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=crUf31kFty+p4tLZqX2lhxQ3bGU8H5TDD96xjDFSKlhbLqycGBWHbCNBPhfnaOmZ0
	 LpHMyWfEhRfInM3ZmirEmNwfNFlGseNwuqlHMxtMzvZEz5xI9mE9TBLr8TfwPISaxM
	 7A3FwNCA/SYkwlBdc0+Ao+PbnJbQd3EDrc2TUeg4kpjOPhsr7kQotPc5/joioskQVM
	 AtkQ0SN4/gsazm7EOVcJRF06R/JMeJDtyNebDVl3Cua5ukH370S02MLM1yYLBMgePu
	 g4PRg8mBarLxtZER6O67tqf/JEwrdksilhLTtvxdeSPX9qS9ay0+sJCVhxO+WGKnww
	 9hWDjqk/O5+rQ==
Date: Mon, 14 Dec 2026 16:06:09 +0000
From: Will Deacon <will@kernel.org>
To: Vincent Donnefort <vdonnefort@google.com>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>
Subject: Re: [PATCH] KVM: arm64: Retry a long-term pin of a protected guest
 page on -ENOMEM
Message-ID: <ayAT8ZBHSnGbqChZ@willie-the-truck>
References: <20261209082612.248647-1-fuad.tabba@linux.dev>
 <axpsPsUK67f2h7HA@google.com>
 <axx4FRMNEwMseO3Q@willie-the-truck>
 <CA+EHjTzgWUNkoB3vcqabjLxWmTHqfo2VV7P3mgbvoWkAw0MBfA@mail.gmail.com>
 <ax-3T4S_yZ1cfld9@google.com>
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
In-Reply-To: <ax-3T4S_yZ1cfld9@google.com>

On Mon, Dec 14, 2026 at 09:30:55AM +0000, Vincent Donnefort wrote:
> On Mon, Dec 14, 2026 at 07:54:13AM +0000, Fuad Tabba wrote:
> > On Fri, 11 Dec 2026 at 22:24, Will Deacon <will@kernel.org> wrote:
> > >
> > > On Thu, Dec 10, 2026 at 09:09:18AM +0000, Vincent Donnefort wrote:
> > > > On Wed, Dec 09, 2026 at 08:26:12AM +0000, Fuad Tabba wrote:
> > > > > KVM resolves a protected VM's stage-2 fault by taking a long-term pin
> > > > > on the page and donating it to the guest. For a page in CMA or
> > > > > ZONE_MOVABLE, GUP pins it, finds that it has to migrate the folio, and
> > > > > drops the pin to do so. However, if another vCPU's pin_user_pages()
> > > > > holds its pin on the same folio, the migration fails and
> > > > > pin_user_pages() returns -ENOMEM to the vCPU that was migrating it.
> > > > > That vCPU's KVM_RUN then fails.
> > > > >
> > > > > Rather than return to the guest to take the fault again, which would
> > > > > repeat for as long as something else holds a reference to the page,
> > > > > retry the call once under the mmap write lock. Other vCPUs make the call
> > > > > under the mmap read lock, so they are kept out of pin_user_pages()
> > > > > during the retry. A second -ENOMEM fails KVM_RUN as before.
> > > >
> > > > It feels like we might as well take the write lock directly? The hypervisor
> > > > abort path is serialized anyway.
> > >
> > > Is it? It really shouldn't be, so I'd rather fix that than make it worse.
> > > Which serialisation are you referring to?
> 
>   mmu_lock
>     host_lock_component
>        guest_lock_component
> 
> That's why I am not sure the read_lock before really changes anything.

Sorry, I thought you were saying that the whole vcpu-exit-to-host path
was serialised. The host/guest lock above are only taken when we actually
call back into EL2 to install the new mapping, right? For the concurrent
faulting case we're talking about here, I think the mappings tree should
avoid that, so it's really just the mmu_lock that is the pain and I'd
rather not make it worse.

Will
