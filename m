Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796403655;
	b=U2+joHzb5Gvj9PuvL9GXpeUqAUPrHe3+V0IYCBGbXjafaoI+sRX8ye6GW0j9JWSo6Xx5
	 xEB5oHQ00WC85CmqxgKEnHMRnz/rLPtlHh8yhAYHrleYnlpv2m3EImjzmdHvgDDYeP23m
	 EtVy5T0C3ja63opUHXYz92ZTEwumFII/uDFVFcpDZVJ/vpfP42pU2xQbrASH4WrQsfGBB
	 lzOW2eluYPHesBWqcdZh9c1JKHBHTpeRfu7w2AjosoW+8z+fiD9Xrxnsj2sVoOVWihYSr
	 0UtH9Ajz7EuyPfzKaLHeRfhSXjorK7vNFLvfapQB69EiCZogiGUFneMhfXHoGxiaNfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403655;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QMB4/ybF5jvthqXHrX3LOhmcCPQ9owkIj7Dtu86Wr7c=;
	b=E4/Nn11TbT8OBhMb1C8mAd3IfYAewbu4I3td20lA+ZZ/ZdKoIbt74ZMUBTFO7pdmIXmP
	 9XeKnT+WmtQvZ0EQ0wMg/z9p3mouStBmPQHLF/9cstkFDTv/k/I/5FmPo/519Uj0pm7S5
	 WslDRUFqoIHezP5mdiOhlUf10FRwTH1n3jwIq2jh4Ljz3Sg1ohH75f0nL3NfuGw0R4Pbp
	 CdAyVnt0HoZ3kc8g/6ySw+XxRNMee/y7Q/DzNr/0dAeiYGboKmpVQj61Q7BApzxJQDYkz
	 uCWcCRF6CQ1TSWHUuLrfRQA1booqw4zGT6WixD9O544IhdhvpfTXNDokLKkd3JOulvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jl5QfoZR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FAC2606A32F;
	Fri,  4 Dec 2026 17:00:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jl5QfoZR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E501A1F000CE;
	Fri,  4 Dec 2026 17:00:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796403654;
	bh=QMB4/ybF5jvthqXHrX3LOhmcCPQ9owkIj7Dtu86Wr7c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Jl5QfoZReS+XRkpCNMFO36JLtLZRkzI77lgdsul+O7wGnFNYLZ0tl/T23HM4IlH2d
	 QFUP0N8FQu5QzjmUFo9ZXLyrz3ohOw+vQmGB1Q6z7FQ5/JdbAWhhfh1ZJobtsdqV6q
	 Z3oCnpr0n33kR7dmQoQ8/jKtEjWsQMNo49xyVrxj/c/Zic1W4SFumyiGShzqLfIxiS
	 w/VTsN1vXz+54rgsp9tJinkAS1+El4c2Q8nsrUHVkjjsfXIud6DCwfbTj1ZCNMTLqS
	 dANzIoFDxWE5d00kPH/XEhZyALUQNfQwAjuv9oy5Q0ciZQX6SFeU7GYRasrHPS6B3f
	 HyfDHUx0ylz1A==
Date: Fri, 4 Dec 2026 17:00:46 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Alexandru Elisei <alexandru.elisei@arm.com>
Cc: maz@kernel.org, oupton@kernel.org, fuad.tabba@linux.dev, 
	joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	will@kernel.org, mark.rutland@arm.com, linux-perf-users@vger.kernel.org, 
	catalin.marinas@arm.com, james.clark@linaro.org
Subject: Re: [RFC PATCH v7 00/28] KVM: arm64: Add Statistical Profiling
 Extension (SPE) support
Message-ID: <axLiNlDvWnpTICIp@pazuzu>
References: <20260903160623.315525-1-alexandru.elisei@arm.com>
 <auy-TwnMbIn-r2xl@gremlin>
 <au29ACRXFEOXaWPV@raptor>
 <avs9oxfRNGiIi8an@gremlin>
 <av8Uy763VmZPA4RR@raptor>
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
In-Reply-To: <av8Uy763VmZPA4RR@raptor>

Hi Alex,

Sorry for the delay in getting back to you on this!

On Thu, Nov 19, 2026 at 03:24:59PM +0000, Alexandru Elisei wrote:
> Hi Lorenzo,
>
> > I want to separate out the gmem bit though, replying below:
> >
> > >
> > > [1] https://lore.kernel.org/kvm/alE3jRLtYeq-WesA@kernel.org/
> > >
> > > >    whether it might be possible to, on SPE first run, prefault the ranges
> > > >    there, and make that a condition of using it? Relatedly, KVM could
> > > >    reject non-guest_memfd memslots for an SPE VM rather than trusting
> > > >    userspace there too.
> > >
> > > I'm not sure that's the best idea. Mainly two reasons:
> > >
> > > 1. KVM will be imposing the condition that *all* writable memslots be backed by
> > > guest_memfd, and *all* memory backing these memslots be pre-faulted and
> > > effectively pinned.
> >
> > I mean this really is a requirement for SPE to work at all, since the guest is
>
> Broadly speaking, yes. The requirement is that when running in a VM, the
> buffer shouldn't encounter faults that wouldn't happen when running on
> baremetal. This translates into when the guest attempts to write a record
> to memory that is valid and writable from the guest's point of view, there
> shouldn't be any faults due to that memory not being mapped at stage 2.

Right yes.

>
> The only reasonable way for KVM to achieve this with the current
> architecture is to map at stage 2 all the memory that the SPE buffer might
> be expected to use.

Yeah.

>
> > effectively deciding which memory is being used for SPE (I think it's perf AUX
> > memory right?)
>
> Yes, it's from the AUX buffer, and in the current version of Linux, perf
> core hands it over to the SPE driver to program the buffer with.

Right, but each perf session allocates new AUX pages so that memory can come
from anywhere.

Also I think the stage-1 page tables have to stay present in stage-2 as well
right? And those are ordinary GFP_KERNEL allocations that can come from anywhere
also.

>
> >
> > I think given that it's guest-designated _and_ the guest has no idea which parts
> > of memory are 'SPE safe' and 'SPE unsafe', this is a requirement.
>
> KVM's job, broadly speaking, is to virtualize the architecture. KVM doesn't
> get to decide what guest is running, that is all on the host userspace.
> Host userspace can run a version of Linux much older than the host, or much
> newer. Host userspace can run another operation system (Windows, FreeBSD,
> etc), or something that is not a conventional operating system at all (like
> kvm-unit-tests). Host userspace is also responsible for configuring the
> guest VM, and describing the virtualized hardware to the guest.
>
> Can you guarantee that such a guest, that doesn't know which memory is safe
> for SPE, doesn't exist and will never exist?
>
> Because without that guarantee, my point is that userspace is in the best
> position to know what a guest can, and cannot do, and I think it's best to
> let userspace decide which memslots to pre-fault.

I'm coming at it from the point of view of somebody enabling SPE and expecting
things to 'just work', and get back _seemingly correct_ profiling data that is
just missing parts.

That's kind of the worst possible failure mode - not clearly broken, very easy
for the user to hit + they might rely on that data only later for it to turn out
to be wrong.

So if you could get KVM to just set things up to work that'd be ideal.

BUT. The more we discuss it, it's becoming clear that things are simply more
complicated than that.

And, delightfully, Mark R has made a great suggestion here that neatly addresses
this by getting rid of that _implicit_ bit.

>
> I guess this all sounds theoretical and quite thin. So, an example, though
> a rather hand-wavy one: add a new command line parameter in Linux that
> works somewhat similar to hugetlb_cma, but for aux buffer allocations, and
> use it to describe a slice of guest physical memory which will be used by
> the SPE buffer. KVM will be none the wiser about all of this, because it's
> the host userspace that decides what operating system to run inside a VM
> and how command line parameters are supplied to the guest OS. With this
> approach, host userspace can decide to create a separate memslot to
> describe this guest memory, use guest_memfd as the memory provider for the
> memslot, and pre-fault this memslot only, not the other memslots that
> describe system memory.

I think the problem with this is that the _guest_ controls the SPE VA regardless
of what the host does, so the place where you're deciding things (host memslots)
is disconnected from the thing that can decide where the SPE buffer is (the
guest).

So I don't think there's any getting away from the requirement that guest RAM is
guest_memfd-backed.

However, Mark's suggestion gives us a way of handling this better.

>
> >
> > >
> > > There are use cases for writable memslots to describe guest memory that won't be
> > > used by SPE. First thing that comes to mind would be paravirtualized interfaces
> > > between host userspace and the guest. For example, pvtime - kvmtool creates a
> > > RAM memslot for pvtime (i.e, non-read-only memslot), and it looks to me that
> > > qemu does the same (but my knowledge of qemu is severely limited, so I might be
> > > completely wrong).
> >
> > I don't think any of this is disallowed by the gmem requirement.
>
> It's not, but why should all of the virtual machine managers that have
> these paravirtualized interfaces, interfaces that have worked just fine
> until now, be required to modify them just so they can enable SPE?
>
> Or have I misunderstood what you are proposing?

No, but that's a direct consequence of how SPE functions and it only impacts a
VMM which specifically opts in to SPE, and you're already saying yourself that
it has to shift over to guest_memfd and pre-fault it all, so we're outside the
band of 'ordinary use case' already :)

But I do take your point that clearly some stuff is much more of a pain to
subject to this requirement than other stuff, that's a real issue and (again, to
repeat myself :P) happily Mark R's suggestion lets us bridge these two things
neatly.

>
> >
> > >
> > > Then there's also the possibility that a guest might want to assign a slice of
> > > RAM for use by SPE, to avoid pre-faulting and pinning the entire VM memory. In
> > > this case, userspace will want to have *only* the memslot describing that slice
> > > pre-faulted and pinned, and not the rest of system memory.
> >
> > As above, there's just no way for userspace to know which bits of memory are SPE
> > safe and which are not. So I don't think this works.
>
> As above, I disagree :P.

Haha that's fine :) I think we're getting to a solution here though!

> > OK, so maybe the right path then is to keep the prefaulting with userspace, but
> > I really do think we have to have KVM reject a writable non-gmem memslot once
> > SPE is enabled for the VM (and reject enabling SPE if one already exists).
> >
> > That should be relatively straightforward and avoids at least the most broken
> > userland mistakes.
>
> I understand where you're coming from, and I do agree that KVM should do
> something if userspace doesn't pre-fault guest memory. But I think we have
> different opinions about what exactly KVM should do in this case.
>
> I had a chat with Mark Rutland about patch #26 from this series ("KVM:
> arm64: Map memory on a SPE stage 2 fault"), and he suggested something that
> I find very appealing, which I think solves this problem: when SPE reports
> a stage 2 fault, instead of KVM mapping the memory at stage 2 and trying to
> pretend like it never happened, KVM_RUN returns to userspace with an error
> describing the fault.

Yes lovely :) thanks Mark!

As above that solves the implicit-failure problem.

I did want to nail down what 'KVM_RUN returns to userspace' means here though -
it stops with an error report right?

>
> If the stage 2 fault was caused by a bug in KVM, then this lets userspace
> know that something is wrong with KVM and SPE might be unreliable.
>
> If the fault was caused by a bug in the virtual machine manager (by not
> pre-faulting the memory, or because it punched a hole in the guest_memfd
> file, or something else) then userspace will know that something is wrong
> with the virtual machine manager.
>
> It might even be on purpose - for example, host userspace wasn't sure that
> the guest will use SPE and didn't want to pay the cost of pinning the
> memory upfront. Now that the guest has started using SPE, userspace can
> pre-fault that memory.
>
> In all cases, userspace will be in the best position to take corrective
> measures - resume (and possibly log the error to be investigated later),
> kill the VM, or anything else in between.

I'm not loving the resume aspect here. The error means the VMM wasn't set up
correctly and resuming is just going to result in missing records right?

Again I'm concerned about this leading to people not realising they've not got
the records they should have which is the worst possible failure case.

Simply resuming and logging sounds like us ending up with the same problem we
had originally.

So I think _KVM_ shouldn't quietly clear the fault (even if logging) + carry on
if the VMM re-enters - either the vCPU can't be run again or less severely - the
fault gets injected into the guest so whoever is profiling can see the session
fail.

Obviously open to other ideas as to how we could ensure that a 'missing data and
doesn't realise it' situation doesn't arise here also :)

>
> I really like this idea. Thoughts?

Yeah, as you can tell from the previous replies I do like it :)

I do think it's really important here to be clear to users as to the requirement
and WHY, though.

The error should be indicative not that an ordinary error occurred but rather
that the setup is _wrong_ in some way.

And I think we have to be very careful to document this correctly - the guest
controls the buffer VA so it can be anywhere in memory so for any regions of
memory that aren't gmem/pre-faulted - you are explicitly trusting the guest not
to point SPE there :)

> > > > 5. Errata handling - the default already disallows SPE on the affected
> > > >    silicon, which seems right. I wonder whether kvm-arm.ignore_spe_errata
> > > >    should exist at all though, other than in some sort of debug mode.
> > >
> > > It is intended as a debug/development option, to be used only when the VMs are
> > > trusted. As to why it's there, it's there because without it, SPE would be
> > > disabled on all the machines that I have access to, and I suspect systems not
> > > affected are few and rare between.
> >
> > Ack ok that clarifies that :) let's then clearly mark that as such
> > e.g. 'debug/development only, trusted VMs only' in the documentation, and
> > tainting the kernel if it's enabled, I think, would be sensible.
>
> Agreed, this needs better documentation :)

Thanks!

>
> Thanks,
> Alex

--
Cheers, Lorenzo
