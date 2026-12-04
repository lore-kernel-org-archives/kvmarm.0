Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401634;
	b=oI84hQpKthhv94ta6B+zkSJcqm7lC/EtuREijyCodkxoll3HE8Oeyf1bkoD0CPWxAZmS
	 b5l+8Wi2EdT9yrafVvL0zSS7IHhQlyFCDQqrzasF31ruiODQsu2pSlhGU7c4YskaMUFK7
	 GGbbzvuk3yKbnaFcXvzqm5Q3jeDrebYXjRUEQRe9OheJCICk3QDn6prBynsCTFGGrfzxp
	 QFZ8z7dmSMOT0ANTEdNZiYcbw5dNWoAyoL7zJ/OofQrO38FoVosEVO0Wu9FDpdcsA6Pwh
	 /dcFoP3RcLtw6d/tqXp2KYeWEAl35WXuO4AJEraPZg/xKPQgnieijNEh8c+SUIZvpcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401634;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=DjXJ3/qEEERMPMMoHNamA/MlHqd/eYLRLyVdZEI0CEw=;
	b=JXB3pfohlylBxkiztgGP7DEP7pRsQxLSKNd63i4Wr9Bb3iGFA+Tb5t0agSo6FK4AJ875
	 ZTJn+qM2F2lD2ENV2Mxd8FaESSYPPkVDszZVP1jqjEyFs2kl4mexOHiCmzm73bmISqazi
	 LhT5bc/a5DQ7zn3fHm3iZQJr85mOmYQGujs9i2KH53EvpM63L2BiB1L9IEsrUZKh0g4c/
	 tvL4LeLY3brLUXkya36fBfD/YTasoPKa4/F757FnRPJeXKJuBuEfetjSYan1rAtFEzbvt
	 25/NCAs3ljXRGAQJsV64iK+SnbTRJ7fXf9WbrO1GVpp68ci69CworAqCwyS6eGsmEcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WVMDpbK2;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C3D72606A32C;
	Fri,  4 Dec 2026 16:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3D72606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WVMDpbK2
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C910614BF;
	Fri,  4 Dec 2026 08:27:09 -0800 (PST)
Received: from [10.0.128.193] (e122027.cambridge.arm.com [10.0.128.193])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D6E443F632;
	Fri,  4 Dec 2026 08:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796401632; bh=2WIAmtMGnudIuR7/aICmZbndOp5ZCdtE1ltOF8aHMfk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=WVMDpbK2xFjfSth6Mg0/vnD7d+YmrimlD0FpBgsWoGcja0qYcdawsnPzNAednNHU2
	 bRHEL192qS4aeYfW1mz1qMyRUQ3UMNaGibEwy0MirpJ+skyi5xGR6azYUXv/nyw83q
	 KJcRxVvoVUXGEtU/YxOpvedYJ7zKTKE2gQHO/X/Q=
Message-ID: <43120ed4-55de-459d-b860-7e57ac0c3fd5@arm.com>
Date: Fri, 4 Dec 2026 16:27:04 +0000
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
Subject: Re: [PATCH v6 10/11] KVM: arm64: CCA: Support runtime faulting of
 memory
To: Kohei Enju <enju.kohei@fujitsu.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
 Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
 Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>,
 Oliver Upton <oliver.upton@linux.dev>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
 <yuzenghui@huawei.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>,
 Alexandru Elisei <alexandru.elisei@arm.com>,
 Christoffer Dall <christoffer.dall@arm.com>, Fuad Tabba <tabba@google.com>,
 linux-coco@lists.linux.dev,
 Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
 Gavin Shan <gshan@redhat.com>, Shanker Donthineni <sdonthineni@nvidia.com>,
 Alper Gun <alpergun@google.com>, "Aneesh Kumar K . V"
 <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>,
 Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
 Lorenzo Pieralisi <lpieralisi@kernel.org>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-11-steven.price@arm.com>
 <axLa231LNq3xPN1Z@FCCLS0092175.localdomain>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <axLa231LNq3xPN1Z@FCCLS0092175.localdomain>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 04/12/2026 15:32, Kohei Enju wrote:
> On 12/04 11:57, Steven Price wrote:
>> At runtime, if the realm guest accesses an IPA without a stage-2
>> mapping, then KVM fixes up the stage-2 mapping for the backing memory.
>>
>> For memory in the lower (protected) region of IPA, verify that the
>> corresponding guest_memfd page is private before delegating to the RMM.
>> The RMM then maps the delegated page into the Realm.
>>
>> For memory in the upper (shared) IPA region, map the backing page as
>> non-secure memory. Check that a guest_memfd page is shared when the
>> fault uses guest_memfd; ordinary userspace-backed memslots can only be
>> mapped at unprotected IPAs and follow the normal user memory fault path.
>>
>> If the fault IPA and guest_memfd attributes disagree then exit to
>> userspace with KVM_EXIT_MEMORY_FAULT so the VMM can perform the required
>> conversion. If a shared IPA has no memslot, KVM follows the existing
>> MMIO or abort-injection path. The latter can result in injecting a SEA
>> to the guest.
>>
>> Realm faults may need to create RTTs, including when updating a
>> mapping after a permission fault. Take the write side of mmu_lock
>> and top up the MMU cache for these faults. Do not pre-fault Realm
>> memory.
> 
> Hello Steve,
> 
> Not a review comment, but just a question for clarification.
> 
> My understanding is that this series and the following ones aim to
> provide basic CCA/KVM functionality, leaving out optional features for
> the initial upstream support.
> 
> I've been looking into supporting pre-faulting for CCA/KVM in the
> future, and I'm not aware of any architectural blockers.
> 
> Are you aware of any potential blockers or limitations that might
> prevent us from supporting pre-faulting in the future, or is it simply
> being left out for now as an *optional* feature, as I assume?

(I assume you mean stage-2 pre-faulting - i.e. populating the guest's
IPA-to-PA translations with KVM_PRE_FAULT_MEMORY, pre-faulting the
guest_memfd itself isn't specific to CCA.)

There's nothing architectural preventing pre-faulting. The host is free
to proactively map the protected memory into the guest before the first
fault.

My reasons for leaving it out now are:

 * It's obviously an "optional" feature - and I'm trying to focus on
getting enough support to boot a guest before looking at more features.

 * As a feature it could hide bugs - faulting is the more complex path,
so I've wanted to focus testing on that path rather than the pre-fault
path which is naturally less racy.

 * It's a performance feature and I'm currently doing most of my testing
on a model. So I've no way of meaningfully telling whether it's actually
useful in reality. Although my suspicion is that it could turn out to be
important.

Note that KVM_PRE_FAULT_MEMORY is a VCPU ioctl, but the RMI API executes
it on the realm descriptor - so I'm not sure how much benefit there
would be to running multiple in parallel.

My assumption is that KVM_PRE_FAULT_MEMORY would be treated as a "first
VCPU run" and would trigger the realm setup (kvm_activate_realm()), but
that's certainly an area of uAPI that needs nailing down.

Let me know if you do come up with an implementation - hopefully it
won't be too long before we move on past the basic functionality.

Thanks,
Steve

