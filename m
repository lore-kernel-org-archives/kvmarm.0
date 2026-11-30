Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069144;
	b=ABaT/gcENX20DnBl0AV9Jkkf++J486p4xg6R6rOuO7ifaEMH00iIKrc0mIbiOomZaLk5
	 pZ2KWbGygCQGHsLi1jtZ4zIv4jo1C5pSWmNZCBLkjgab9ltyLMVBSJ7yuA4t9wEafLfSe
	 tAo5rrjp3AvSNGIx9i+h6dvo2/kJzCKZRDh47YnF34LNiyEbSxF4Jimere3hlFyMK2DmX
	 sg9JJhr8qmLBcLuUTh9KxLuhC2KBiAQSpngz+v0fN6g9bVKk8WmyoRgzKU3dQzmXm8XlF
	 /q49WMzbuZ4aJvXVyC5u+lbgV/HHYWaxXstYmd5e8Xhr2f3dUHmYVzv0Knvoin7ib2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069144;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=jMB+m3DDrnNthyn5KkDikAG8QnaIax1ytkSmr/UdZzE=;
	b=zPWa/UOl914CvmTN13pCLFLUgWnE6SAevk3AUtqpJOiMfFZQTXE6Iytcf0MCHs1IIrjW
	 IerMe/4Y+DjuELekglW/060HNLJA7Vg4LPyvBpdMjobkppK5dLueI+zzEfS5BkNSzwAKJ
	 8wQkfSOJ4TwxDhNQfiq/KeE7baHC6y0pn4nDbm6YvhS8QsRC5TDq5MHhBq7A9xcRCSLVA
	 84UTGb8WpUAaVKywvF0nGkj9sXWbpEc2nqGThAg32winC+eT4jqmdRzISAoF6JHSdoa3y
	 AHRnEeFcJxvKur7jcBNx+Q4ZvCXxsXgvFtEgfVmp7hchDDVInEbG/s9LuHQz0229FMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fYFKqbpL;
	arc=none smtp.remote-ip=91.218.175.135
Received: from mta0.migadu.com (out-135.mta0.migadu.com [91.218.175.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD811606A31A
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 20:05:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD811606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fYFKqbpL
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=cWEnYVSHbvdmQu86yvcwqqPsPiR/WIJmhDne9jebVPE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796069140; v=1; x=1796673940;
 b=fYFKqbpLgpeaJXxJzlEU4HbKuGpeDAtXofeRMNTxycdT69Ah6kQVExOwbk58I8I9H9r6rRl5
 VdqF3YCGLaErFvLknqCW8AG6u4Oq5FJZW0+0fuXtU2KLFS8WmWP831jgtxwBTVscNfaV1Z3mZzp
 9eVb24tQ38R+P1beyWzhkU6g=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 3475e92e0927e5d4;
	Mon, 30 Nov 2026 20:05:33 +0000
X-Mizu-Trace-ID: 3475e92e0927e5d4
X-Migadu-Flow: FLOW_OUT
Message-ID: <25bc8bdf-53b4-40ad-ad56-db71aedd0d23@linux.dev>
Date: Mon, 30 Nov 2026 20:05:32 +0000
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] KVM: arm64: Size the stage-2 memcache from
 kvm_mmu_cache_min_pages()
To: Leonardo Bras <leo.bras@arm.com>
Cc: ljs@kernel.org, maz@kernel.org, oupton@kernel.org, fuad.tabba@linux.dev,
 joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com,
 yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org,
 mark.rutland@arm.com, kvmarm@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 riel@surriel.com, shakeel.butt@linux.dev, kernel-team@meta.com,
 rkeilty@meta.com, atish.patra@linux.dev, dgreid@meta.com
References: <20261130143039.867874-1-usama.arif@linux.dev>
 <aw2VqAAs4yhdeqY7@LeoBrasDK> <73b7f0a4-9cee-4fad-ae61-667dafd035f9@linux.dev>
 <aw3AnC5-mg-do28R@LeoBrasDK>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <aw3AnC5-mg-do28R@LeoBrasDK>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 30/11/2026 10:29, Leonardo Bras wrote:
> On Mon, Nov 30, 2026 at 05:31:19PM +0000, Usama Arif wrote:
>>
>>
>> On 30/11/2026 07:26, Leonardo Bras wrote:
>>> On Mon, Nov 30, 2026 at 06:30:39AM -0800, Usama Arif wrote:
>>>> When fewer than kvm_mmu_cache_min_pages() pages are left, a stage-2
>>>> fault that may need new tables refills the vCPU's memcache to
>>>> KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE, 40 on arm64. A map allocates at most
>>>> one table per level below the preallocated root, which is
>>>> kvm_mmu_cache_min_pages() and at most 3 pages. Only vCPU destruction
>>>> frees the memcache, so whatever a refill leaves unused stays allocated:
>>>> up to 2.5 MiB per vCPU with 64 KiB pages. On a 64 KiB host running 101
>>>> VMs with 4 vCPUs and 1 GiB each, the memcaches held 986 MiB, against
>>>> 25 MiB of stage-2 tables in use.
>>>>
>>>> Size the memcache at twice the largest kvm_mmu_cache_min_pages() of the
>>>> VM's stage-2s instead,
>>>
>>> Why 2? New heuristic to replace the current one? :P
>>>
>>> But really, do you have any performance numbers for 1, 2 and 4+ worst-case 
>>> block split maps? That would be good to have as a reason for picking a 
>>> multiplier.
>>>
>>
>> 2 is the smallest multiple that does what Marc asked for on v1, a
>> capacity that covers more than one mapping per top-up [1].
>>
>> I put numbers in the commit message below and in [2] for using 
>> a fixed value of 40 vs 2 x kvm_mmu_cache_min_pages() and didnt see a
>> regression so didnt see a reason to test other multipliers, as that would
>> just be wasting memory without any performance benefits?
> 
> You tested for 2x, I asked if you also tested 1x, 2x, 4x, and so on.

Ah sorry, maybe I am confused.

So the reason I am saying I only did 2x is because Marc asked for a capacity
that covers more than one map per top-up (so that ruled out 1x),
and using 2x didnt show any regression for block splitting and faults,
so I didnt see a reason to test for 4x as thats just allocating more memory
without any benefits.

> 
> I am not 100% sure Marc asked for a multiple like that, but even if it was, 

Ah no not at all, Marc just said he wants more than one map per top-up.

2x was something I did. I asked if 2x made sense in [1].


> he seems to be worried about performance on block splitting and re-faulting 
> (as you tested). Having 1x, 2x and 4x at least would help us better 
> understand the kind of impact that would have.
> 

Sure! I have attached it below.

>>
>>>> so that each refill covers at least two
>>>> worst-case maps. With NV, the vCPU's memcache also feeds the shadow
>>>> stage-2s, and a memcache's capacity can't change once used, so record
>>>> the largest value as each stage-2 is initialised. The VM's stage-2 is
>>>> set up at VM creation and the first shadow stage-2s by the first
>>>> KVM_ARM_VCPU_INIT, before any vCPU can fault, and later shadow stage-2s
>>>> have the same size. kvm_phys_addr_ioremap()'s temporary memcache uses
>>>> the same capacity, so arm64 no longer uses the value of
>>>> KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE.
>>>>
>>>> With a 48-bit IPA, the capacity is 4 pages with 16 KiB and 64 KiB pages
>>>> and 6 with 4 KiB pages; with the default 40-bit IPA, 2 and 4. On the
>>>> host above and on a production host also running 101 VMs with 4 vCPUs
>>>> each, both with 64 KiB pages and 48-bit IPA VMs:
>>>>
>>>>                      memcaches                saved
>>>>                      before      after
>>>>   host above         986 MiB     81 MiB       905 MiB
>>>>   production host    869 MiB     <= 101 MiB   >= 768 MiB
>>>>
>>>> A memcache now refills at most once every two tables, as a capacity of
>>>> 4 does with 4 KiB pages and a 48-bit IPA. Measured that way, per fault
>>>> for the median vCPU, one VM at a time:	
>>>>
>>>>                                         40           4
>>>>   2M blocks split under dirty logging   4.9-5.1 us   4.9-5.0 us
>>>>   1G block split, then refaulted        2.7-2.8 us   2.8 us
>>>>   every fault allocating a table        4.0-4.1 us   3.7-4.1 us
>>>>
>>>
>>> Would be nice to have numbers for 16k and 64k as well, as longer tables 
>>> may just in case longer tables have different impact. If you run them, 
>>> please share the numbers for the whole operation, instead of a per-fault 
>>> version, as well as which code you used to test this, so people can 
>>> reproduce if they want. 
>>>
>>
>> I tested above with 4K, 16K and 64K base pages and the numbers are
>> similar, i.e. no regression found.
>>
>> Full disclosure, the benchmark was generated by LLM and I didn't
>> want to put LLM crap in reply, but I can share the raw results and
>> benchmark if you would like.
> 
> I think it's now even more important that we see the tests, as the 
> LLM-generated one could be measuring stuff wrong.
> 
> Also, the results are important, mainly if they are composed with the 
> multiplier in the previous comment.  
> 

Sure, the tests are at [2] and [3]. You need [4] if you want to iterate
quickly.

I ran them on one Grace host (72 CPU). The minimum is the 3 pages with
4K and 2 with 16K and 64K, so the capacities are:

               40    4x    2x    1x
  4K           40    12     6     3
  16K, 64K     40     8     4     2

Each run creates 16 VMs with 4 vCPUs, one VM at a time. Each vCPU times
its KVM_RUN with CLOCK_MONOTONIC until the guest exits through MMIO at
the end of the phase, and the programs check that every store landed.
Each cell is the median of the 16 VMs, given as the range over 3 rounds.

  split   kvmsplit. Each vCPU writes one page of every huge page in its
          1 GiB share, so stage-2 maps them as blocks. Then dirty
          logging is enabled (no eager splitting) and each vCPU writes
          another page of every block, so each write splits a block and
          allocates a table: 512 2M blocks per vCPU with 4K, 32 32M
          blocks with 16K, 2 512M blocks with 64K. Time per VM: the
          slowest vCPU's split.
  sparse  kvmsparse. 8000 one-page memslots per vCPU, one last-level
          table span apart, so every fault takes a table and the
          memcache refills as often as it can. Time per VM: from the
          first KVM_RUN to the last vCPU's exit.

  ms per VM          40           4x           2x           1x
  4K   split         2.59-2.82    2.60-2.68    2.60-2.66    2.65-2.68
       sparse        31.4-32.5    30.4-31.5    30.2-31.9    30.3-32.1
  16K  split         0.157-0.184  0.197-0.205  0.198-0.206  0.197-0.205
       sparse        36.1-37.4    36.0-36.6    35.6-37.9    35.6-36.5
  64K  split         0.025-0.026  0.026        0.026-0.027  0.028-0.029
       sparse        51.9-52.3    50.2-51.6    49.8-50.8    50.4-52.4

The capacity makes no difference beyond the noise, down to 1x.


>>
>>>> Suggested-by: Marc Zyngier <maz@kernel.org>
>>>> Signed-off-by: Usama Arif <usama.arif@linux.dev>
>>>> ---
>>>>  arch/arm64/include/asm/kvm_host.h |  2 ++
>>>>  arch/arm64/kvm/mmu.c              | 19 +++++++++++++++----
>>>>  2 files changed, 17 insertions(+), 4 deletions(-)
>>>>
>>>> diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
>>>> index 97332ffcb1300e..e96c6208686240 100644
>>>> --- a/arch/arm64/include/asm/kvm_host.h
>>>> +++ b/arch/arm64/include/asm/kvm_host.h
>>>> @@ -413,6 +413,8 @@ enum kvm_arm_vm_flavor {
>>>>  
>>>>  struct kvm_arch {
>>>>  	struct kvm_s2_mmu mmu;
>>>> +	/* Capacity of the vCPU stage-2 memcaches */
>>>> +	int mmu_page_cache_capacity;
>>>
>>> Why add a new struct member here, if you could instead use your 
>>> (MULTIPLIER * kvm_mmu_cache_min_pages(mmu) when you need it?
>>>
>>> You are already calculating kvm_mmu_cache_min_pages() anyway, so it's just 
>>> one extra operation, see below...
>>
>> Because a memcache has to be topped up with the same capacity every
>> time, and with NV the vCPU's memcache is topped up for more than one
>> stage-2.
> 
> Ah, I see, the cache is the same based on a vcpu, and the S2_mmu depend on 
> it being either the canonical mmu or a nested one. I had previously misread 
> and thought that you were saving the capacity at the s2_mmu instead of 
> kvm_arch.
> 
> I still think there is a better way of doing this, maybe calculating the 
> maximum levels a current pagesize could have.
> 
> Somethink like:
> 	capacity = VTCR_EL2_SL0_TO_LVLS(0b10);
> 
> Since a guest never have a smaller pagesize, this could be safe, and ends 
> up being compile-time as well.
> 

Agree that a host-wide value would be nicer: it drops the struct member
and the reasoning about when the shadow stage-2s are initialised, and
it can be compile-time. SL0 = 0b10 isn't the deepest stage-2 with 16K
pages, though: with LPA2 and a 52-bit IPA it has 4 levels (SL0 =
0b11).

How about we size the cache for the deepest stage-2 KVM can
create, the one for a 52-bit IPA? No stage-2 can be deeper: neither a
VM's IPA nor the shadow stage-2s' can exceed kvm_ipa_limit, and
kvm_ipa_limit is at most 52 bits.

Something like below maybe?

diff -urN a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
--- a/arch/arm64/kvm/mmu.c	2026-11-17 16:28:54.000000000 -0800
+++ b/arch/arm64/kvm/mmu.c	2026-11-30 11:39:13.490652336 -0800
@@ -1289,6 +1289,9 @@
 				    kvm_host_pa, mc);
 }
 
+/* Two maps on the deepest stage-2, which has a 52-bit IPA */
+#define KVM_MMU_CACHE_CAPACITY	(2 * (stage2_pgtable_levels(52) - 1))
+
 /**
  * kvm_phys_addr_ioremap - map a device range to guest IPA
  *
@@ -1317,8 +1320,8 @@
 	guest_ipa &= PAGE_MASK;
 
 	for (addr = guest_ipa; addr < guest_ipa + size; addr += PAGE_SIZE) {
-		ret = kvm_mmu_topup_memory_cache(&cache,
-						 kvm_mmu_cache_min_pages(mmu));
+		ret = __kvm_mmu_topup_memory_cache(&cache, KVM_MMU_CACHE_CAPACITY,
+						   kvm_mmu_cache_min_pages(mmu));
 		if (ret)
 			break;
 
@@ -1672,7 +1675,7 @@
 	int min_pages = kvm_mmu_cache_min_pages(mmu);
 
 	if (!is_protected_kvm_enabled())
-		return kvm_mmu_topup_memory_cache(memcache, min_pages);
+		return __kvm_mmu_topup_memory_cache(memcache, KVM_MMU_CACHE_CAPACITY, min_pages);
 
 	return topup_hyp_memcache(memcache, min_pages);
 }

That's 6 with 4K and 16K pages and 4 with 64K. VMs whose stage-2 has
fewer levels keep a few more pages per vCPU than this current revision
though.


> [...]
>>
>> I tried your MULTIPLIER * min_pages version under QEMU with
>> kvm-arm.mode=nested: 4K pages, an IPA limit of 52 bits, and a 40-bit
>> IPA VM whose L1 runs an L2. In all six runs, across two tests, L2's
>> first fault that needs a refill hits that WARN_ON_ONCE() and KVM_RUN
>> fails with EIO.
> 
> Out of curiosity, is it fully KVM, or are you using QEMU to emulate a 
> 4k-pagesize host?


QEMU emulates the host. I don't have hardware with FEAT_NV2, so L0 is a
4K kernel booted with kvm-arm.mode=nested in qemu-system-aarch64 with
TCG (-cpu max, virtualization=on). Only the NV tests ran that way,
the numbers above are from the Grace host.

> 
> Is it hitting with which value for MULTIPLIER?
> Ah, you mean based in the version that multiplies  
> kvm_mmu_cache_min_pages(), yeah, as I mentioned above, you were right in 
> not using the min for that.

Any multiplier hits it, because the VM's stage-2 and the
shadow ones have different kvm_mmu_cache_min_pages(), 2 and 3 there.

> 
> Thanks!
> Leo


[1] https://lore.kernel.org/all/d2b6e735-a685-4e79-bb39-2fb75ebecd09@linux.dev/
[2] https://gist.github.com/uarif1/8c52fd4c1fc6f82e8fb5eb1a1ff25411
[3] https://gist.github.com/uarif1/43164a1c3767aefff38ab5ed558919e6
[4] https://gist.github.com/uarif1/ca0edf254a28ca1b246a6054c40016e6

