Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387763;
	b=dmKKndgOc2PeYhuloNjlIQiYuitm5iAIjmMgsmoiV9ScXMWoTw78Zg+ET1VlharjsDeb
	 ez27NveEAHdjoynwpTxm5FhurJfZBl869ONrXGNs3jWG+6O4M8unRdJ2R69jOkUR0wKKV
	 h4XNVkUx8Wlo3a6DjJVM3MWU8hLmT9lHqfzASmOBSjQzcIZvZSELUbJtzhXAPZC3QFsHX
	 v3JEo+nCtVra+Wlxz1yo1ayLPf3zc6S9cUhwsViRv9WtGXKV+Nv7oN/17PNVwPZITb8Xj
	 zppO7alkE2A0RcgIcwuuVTmFC9aJE8W5fkHCtRJN2i/nvo8acW5nRHRf16Fde989z6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387763;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=PDKrnL5CugB3fA8ven5wjvLzPO9vCuue6lpSxsfKYbk=;
	b=15qWLMi3Yx6VHccPDhl4wVow6UZtbs15N4rFuzyk4siww28DsT/5yoxO9gj088M0ntXw
	 vrTNmUVFQ8BvqlbeemY7in0+QeuuMWfzbbc8JdVX2+jY1oGoHtzr/n1PKQ8IkoiS4Gc2+
	 Zc2w9jQXUliAPObAdDveuYikvvG7R0oYjstIDL7AH9EkY7NpPj0Np4kO8YPC1ukpQuZj6
	 2nBV1sP7urskJL0MtkdkserdEjyjd7m36isle5B+92jju9ExhuTkotbQbiXV/KipOjJC1
	 RF0N/woa/J1i5BPXX/d8FS38QiWQijgQS+JAD+YHFcGHQwvQAXwqEJ2TfxFDXz7B4uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=TWKEvh3P;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4B494606A32D
	for <kvmarm@lists.linux.dev>; Fri,  4 Dec 2026 12:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B494606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=TWKEvh3P
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B40891477;
	Fri,  4 Dec 2026 04:35:58 -0800 (PST)
Received: from LeoBrasDK.cambridge.arm.com (LeoBrasDK.cambridge.arm.com [10.2.212.21])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D17FA3F86F;
	Fri,  4 Dec 2026 04:35:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796387761; bh=l6/ma8C8RhsLWYvZtbwPGs0AeRrOz+nSnJXc/esciYM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=TWKEvh3PEDEKSG1Fg7Fa7zvE2RRiVv4rWsTKtjxvm3DrwKXPro3Wqya4LbEO/dLsc
	 AO2TsvxrJ54j7mpR0YfuQwOAjJN5rrxWH0Ky3qQjUdnXkfL0NIheCo6NBX870e7KfO
	 MlwIUgQcRWhk1tojsbb3NsI/xB2mUel80YPxV4ag=
From: Leonardo Bras <leo.bras@arm.com>
To: Tian Zheng <zhengtian10@huawei.com>
Cc: Leonardo Bras <leo.bras@arm.com>,
	maz@kernel.org,
	oupton@kernel.org,
	catalin.marinas@arm.com,
	will@kernel.org,
	corbet@lwn.net,
	pbonzini@redhat.com,
	yuzenghui@huawei.com,
	wangzhou1@hisilicon.com,
	yangjinqian1@huawei.com,
	caijian11@h-partners.com,
	liuyonglong@huawei.com,
	tangchengchang@huawei.com,
	yezhenyu2@huawei.com,
	yubihong@huawei.com,
	linuxarm@huawei.com,
	joey.gouly@arm.com,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	seiden@linux.ibm.com,
	suzuki.poulose@arm.com,
	fuad.tabba@linux.dev,
	mark.rutland@arm.com,
	seanjc@google.com,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	skhan@linuxfoundation.org
Subject: Re: [PATCH v5 13/15] KVM: arm64: Add HDBSS buffer size ioctl for dirty-bitmap mode
Date: Fri,  4 Dec 2026 12:35:55 +0000
Message-ID: <axKzq_4xl-lky4Hc@LeoBrasDK>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ca41596c-5784-4321-8673-748b83a0204e@huawei.com>
References: <20260929103655.85107-1-zhengtian10@huawei.com> <20260929103655.85107-14-zhengtian10@huawei.com> <auioRICO9Frhk-zT@LeoBrasDK> <5a096cca-713a-4449-83dc-c763dc06c085@huawei.com> <au30PSHX_UBIIx_Y@LeoBrasDK> <0a0952f9-30b3-4799-b3fc-fb871a7f40d8@huawei.com> <axGay9W103SJXo7S@LeoBrasDK> <ca41596c-5784-4321-8673-748b83a0204e@huawei.com>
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

On Fri, Dec 04, 2026 at 06:57:58PM +0800, Tian Zheng wrote:
> 
> 
> On 12/4/2026 12:37 AM, Leonardo Bras wrote:
> > On Thu, Dec 03, 2026 at 12:56:57PM +0800, Tian Zheng wrote:
> > > 
> > > 
> > > On 11/6/2026 11:37 PM, Leonardo Bras wrote:
> > > > On Fri, Nov 06, 2026 at 06:27:27PM +0800, Tian Zheng wrote:
> > > > > 
> > > > > 
> > > > > On 11/2/2026 11:12 PM, Leonardo Bras wrote:
> > > > > > On Tue, Sep 29, 2026 at 06:36:53PM +0800, Tian Zheng wrote:
> > > > > > > In dirty-bitmap mode, a larger HDBSS buffer lets the guest dirty more
> > > > > > > pages between VM exits, at the cost of memory. The default of one page
> > > > > > > per vCPU is a reasonable starting point, so allow userspace to opt
> > > > > > > into a larger buffer via KVM_CAP_ARM_HDBSS_BUFFER_SIZE.
> > > > > > > 
> > > > > > > The size is specified in bytes through KVM_ENABLE_CAP and must be a
> > > > > > > power of two in [PAGE_SIZE, SZ_2M]: the upper bound is the largest
> > > > > > > HDBSSBR_EL2.SZ encoding, and the power-of-two requirement matches the
> > > > > > > buddy allocator. It must be set before any vCPU is created: -EINVAL
> > > > > > > after vCPUs exist, -EBUSY if already set.
> > > > > > > 
> > > > > > > The capability is rejected in dirty-ring mode, where the size is
> > > > > > > pinned by kvm_arch_dirty_ring_size_updated().
> > > > > > > 
> > > > > > > KVM_CHECK_EXTENSION returns the configured size for a VM, or SZ_2M
> > > > > > > when queried globally with a NULL kvm.
> > > > > > > 
> > > > > > > Signed-off-by: Tian Zheng <zhengtian10@huawei.com>
> > > > > > > ---
> > > > > > >     arch/arm64/kvm/arm.c     | 34 ++++++++++++++++++++++++++++++++++
> > > > > > >     include/uapi/linux/kvm.h |  1 +
> > > > > > >     2 files changed, 35 insertions(+)
> > > > > > > 
> > > > > > > diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> > > > > > > index 5a7046acb62e..eadbf3a88d31 100644
> > > > > > > --- a/arch/arm64/kvm/arm.c
> > > > > > > +++ b/arch/arm64/kvm/arm.c
> > > > > > > @@ -19,6 +19,7 @@
> > > > > > >     #include <linux/kvm.h>
> > > > > > >     #include <linux/kvm_irqfd.h>
> > > > > > >     #include <linux/irqbypass.h>
> > > > > > > +#include <linux/log2.h>
> > > > > > >     #include <linux/sched/stat.h>
> > > > > > >     #include <linux/psci.h>
> > > > > > >     #include <trace/events/kvm.h>
> > > > > > > @@ -203,6 +204,31 @@ int kvm_vm_ioctl_enable_cap(struct kvm *kvm,
> > > > > > >     		r = 0;
> > > > > > >     		set_bit(KVM_ARCH_FLAG_EXIT_SEA, &kvm->arch.flags);
> > > > > > >     		break;
> > > > > > > +	case KVM_CAP_ARM_HDBSS_BUFFER_SIZE: {
> > > > > > > +		u64 size = cap->args[0];
> > > > > > > +
> > > > > > > +		if (!system_supports_hdbss())
> > > > > > > +			break;
> > > > > > > +		if (kvm->dirty_ring_size)
> > > > > > > +			break;
> > > > > > > +		if (size < KVM_ARM_HDBSS_DEFAULT_SIZE ||
> > > > > > > +		    size > KVM_ARM_HDBSS_MAX_SIZE)
> > > > > > > +			break;
> > > > > > > +		if (!is_power_of_2(size))
> > > > > > > +			break;
> > > > > > > +
> > > > > > > +		mutex_lock(&kvm->lock);
> > > > > > > +		if (kvm->created_vcpus) {
> > > > > > > +			r = -EINVAL;
> > > > > > > +		} else if (kvm->arch.hdbss_buffer_size) {
> > > > > > > +			r = -EBUSY;
> > > > > > > +		} else {
> > > > > > > +			kvm->arch.hdbss_buffer_size = size;
> > > > > > > +			r = 0;
> > > > > > > +		}
> > > > > > > +		mutex_unlock(&kvm->lock);
> > > > > > > +		break;
> > > > > > > +	}
> > > > > > >     	default:
> > > > > > >     		break;
> > > > > > >     	}
> > > > > > > @@ -500,6 +526,14 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
> > > > > > >     		else
> > > > > > >     			r = KVM_ARM_EAGER_SPLIT_CHUNK_SIZE_DEFAULT;
> > > > > > >     		break;
> > > > > > > +	case KVM_CAP_ARM_HDBSS_BUFFER_SIZE:
> > > > > > > +		if (!system_supports_hdbss())
> > > > > > > +			r = 0;
> > > > > > > +		else if (kvm)
> > > > > > > +			r = kvm->arch.hdbss_buffer_size ?: KVM_ARM_HDBSS_DEFAULT_SIZE;
> > > > > > 
> > > > > > This whole thing of allowing hdbss_buf_size to be set only once makes
> > > > > > everything more complex. Why do we have this limitation again?
> > > > > > 
> > > 
> > > Hi Leo,
> > > 
> > > I'll drop the -EBUSY gate on hdbss_buffer_size:
> > > 
> > > ```
> > > +		} else if (kvm->arch.hdbss_buffer_size) {
> > > +			r = -EBUSY;
> > > ```
> > > 
> > > On the ioctl design itself, I have two points: one on freeing the buffers,
> > > one on when the size can change.
> > > 
> > > **when to free the buffers:**
> > > 
> > > I will free at vCPU destroy only, which means the buffers live from the
> > > first enable until the vCPU is destroyed.
> > 
> > If that's the case, changing buffer size should return error after the
> > buffer is allocated, if the set value != from current.
> > 
> 
> Yes.
> 
> > > 
> > > The alternative is freeing at disable, but the RELOAD request we send
> > > when disabling only guarantees that every vCPU has left the guest; the
> > > flush runs after the request IPI is acknowledged, so freeing right after
> > > the request returns would race an in-flight drain.
> > 
> > Wait.. reading your current patchset: when you receive the request, you
> > leave the guest and drain the HDBSS buffer. Then you reload stage2 to get
> > the updated VTCR_EL2. I don't see the in-flight drain happening here.
> > 
> > Could you please ellaborate?
> > 
> 
> You're right that the drain completes before the RELOAD is processed. The
> problem is that the disable path doesn't wait for the RELOAD to be
> processed. kvm_make_all_cpus_request() returns at the IPI ack, which is
> before the drain, so free happens while the drain is still in flight.
> 
> ```
> CPU 0                                CPU 3 (vCPU-1, in guest)
> ----------------------------------   ------------------------------
> HDBSS off (shared VTCR)
> kick all vCPUs and wait
> 
>                                      IPI arrives -> exits guest
>                                      IRQs re-enabled
>                                      ack_kick() runs here
> (1) wait returns <------------------
> 
> free the HDBSS buffers
> (2) frees the pages                  drain the HDBSS buffer
>     ^ CPU 3 still reading -> UAF       (2) still running...
> 
>                                      ...
>                                      process the request, reload
>                                      VTCR_EL2 (3) only here
> 
>                                      enter guest
> ```
> 
> Which will cause UAF if we do so without a lock.
> 
> > > Moving the drain
> > > ahead of the request-ack point would mean draining with interrupts
> > > disabled, which is milliseconds on a full buffer. So vCPU destroy is the
> > > simplest correct point.
> > > 
> > > > > > I mean, if we want to restrict size changes after the first hdbss buffer
> > > > > > gets allocated, it makes sense, other than that, I would like to understand
> > > > > > the reason for that.
> > > > > > 
> > > 
> > > Based on the above freeing design, the second point is about when userspace
> > > is allowed to use this ioctl to configure the size.
> > > 
> > > We adopt lazy allocation to save memory, which means the buffers are
> > > allocated at the first dirty-logging enable and freed only at vCPU
> > > destroy, so a VM that never migrates never allocates them. Given that,
> > > the remaining question is **when the size can be changed** (there are three
> > > methods):
> > > 
> > > - Allow changes only before the first vCPU is created. The size is a setup
> > > parameter: no extra state, no races.
> > > 
> > > - Allow changes any time before the first HDBSS enable. This needs a flag
> > > recording that the first enable happened, and the ioctl has to take the
> > > memslot lock to serialize against a concurrent enable.
> > 
> > If you always allocate the buffers for every vcpu at once, you can only
> > check if one of the vcpus has a non-NULL buffer. No need to have a
> > 'enabled' flag.
> > 
> 
> Sure. If we end up going with option 2, we don't need a flag.
> 
> > > 
> > > - Allow changes any time HDBSS is off, even after an enable. This means
> > > freeing the old buffers from the ioctl: serialize against concurrent
> > > enables, drain in-flight exit-path drains, then free and let the next enable
> > > allocate at the new size.
> > 
> > If we opt to free buffers when we disable dirty-tracking, we could only
> > check if there is a buffer already, and then deny in this case.
> > 
> 
> About this problem, please see my analysis below.
> 
> > > 
> > > I think the first two are reasonable. I'd also like to hear your opinion on
> > > this, and I'd really appreciate a reply whenever you get a chance.
> > > 
> > 
> > I still did not get what is preventing us to free the buffer in dirty-track
> > disable. It should all be already flushed by the time we RELOAD_STAGE2.
> > 
> > (If the race is about actually freeing the buffer (not draining), we could
> > do that in the RELOAD_STAGE2, but I don't think it's needed.)
> > 
> > Thanks!
> > Leo
> 
> If we want to avoid UAF, we should lock and wait for all vcpus finish drain.
> The request wait only guarantees the IPI was acked, not that the drain
> finished:
> 
> ```
> CPU 0 (disabling HDBSS)              CPU 3 (vCPU-1, in guest)
>       ----------------------------      -----------------------------
> 
>       HDBSS off (shared VTCR)            running guest
>       kick all vCPUs, wait for           IPI arrives -> exits guest
>       the IPIs to be acked               mode = OUTSIDE_GUEST_MODE
> 
>                                          [IRQs still off]
>                                          if (HDBSS has entries)
>                                              enter kvm->srcu       (1)
>                                          local_irq_enable()
>                                            IPI acknowledged  ----> wait
> returns
>                                          drain the HDBSS buffer
>                                              (2) inside kvm->srcu
>                                          ...
>                                          leave kvm->srcu     ----> sync done
>                                          process RELOAD,
>                                          VTCR_EL2 updated
> 
>       synchronize_srcu(&kvm->srcu)
>       [waits for the last (2) to leave]
>       free the HDBSS buffers
>       (3) no readers left
> ```
> 
> So the UAF can be resolved, but only by adding synchronize_srcu() to the
> disable path and moving the drain inside the SRCU section.
> 
> So here are the three size-change options and how each would be implemented:
> 
> 1. Only before the first vCPU is created.
> 2. Before the first HDBSS enable.
> 3. Any time HDBSS is off.(Need lock)
> 
> Is this explanation clear? And which of the three would you prefer?

Ah, yes, I got it now. Thanks for explaining!

> > (If the race is about actually freeing the buffer (not draining), we could
> > do that in the RELOAD_STAGE2, but I don't think it's needed.)

What I meant by the above is a 4th option, in which we can free the buffers 
when processing the RELOAD_STAGE2 request, such as: 

Reload stage2. If HDBSS was enabled for this vcpu and now is disabled, we 
free the buffer (and zero the buffer variable). Since every vcpu will be 
freeing it's own buffer, we don't need locks, as none will be 
using/draining the buffer when dealing with a request.

Thoughts?

Thanks!
Leo
