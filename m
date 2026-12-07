Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658897;
	b=n437ZrWQThvK2hW0esgErrMwSTgSld9fDVEsxWbWrAQ7HDuoofqUzH2KoFR/lfMtHcyq
	 nNLvJZ7WQeQnBlEPidoyUDRVaQnuxQgiHC5OfPEfQD0LIOUhchgh4C3Lg4Jt2SppJ6N1T
	 rJ/oTYvlYWRP7/V8vtBROIDwioiRe4WkzDi4pxlIk0Vi+6i0LH4hu7Ze8Hxwv7RUDe6rK
	 N06fNqlB+VgjoiBCNxMGoxfyfzYFro02Ad6AMHgF2jmrNhvguSAxkxgydWvaViG5fvwqH
	 2hE8l9927G7fik4nWjdb2ftkyrfe28z42Oj6sq8VqLfXLcDCKFtG3w15i5+6mNP6Yqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658897;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=9lO77BnqcHSccIooRmIpwlN9VKoCrUK6PUFJZh7AeG4=;
	b=SEQTqqXeEDGNUGA2jRmJOWd0JurKTeOfauwVEGMFodhmD+uqUtPtrDJbehnFofjfeVNT
	 PuYjobTp//Rpb1PJs53w4XVatVVFCq0QjCpHpvSY1GANkRvaKptcA+OXLyMN1QgDmgGp2
	 Kqelag1JCIQEmhykbFSPuwDgXcqyfgQPer5GOBDBWOAF1QhalN8I9anzFo644udjjbHBi
	 UpbWwGOiGQz3tKgKXD7Sj8OZAyuRHUI2BiEkBafGq+tJmjzpb8vk4/J6RMXt9KMp3ee19
	 X58tTQL6HT2KTR1zLEH1YiNthuRGN8PELnChGQZ5xVVLOc+Q7cRUNKyvV2jUxeA0xTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=V3C5rn24;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1B8DD606A321;
	Mon,  7 Dec 2026 15:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B8DD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=V3C5rn24
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0E78A1476;
	Mon,  7 Dec 2026 07:54:53 -0800 (PST)
Received: from [10.57.32.129] (unknown [10.57.32.129])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 86E943F632;
	Mon,  7 Dec 2026 07:54:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796658895; bh=aHSDo/fHxxaLNI/cS0CM+mGgKMUn2I5o4KygOpIoX6c=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=V3C5rn24dqVeP42HVTDMB5C8fIJL1minZ0YQo7eBPS9aI3HnP8CKOnXOt8Snt0f/p
	 zs3JIZKtWmix2WJdnQAy05E7OET5mQns4DkadUnbwkfr4tH0izAgdIzdjNSA7dF05p
	 7AjLBvcl3cuWErcAslpfnmdldd9PdNpqkiHaWC7c=
Message-ID: <e9e45876-b626-4f9e-9699-48e4c23b10bf@arm.com>
Date: Mon, 7 Dec 2026 15:54:52 +0000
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
Subject: Re: [PATCH v6 11/11] KVM: arm64: CCA: Add Realm stage-2 MMU
 operations
To: Suzuki K Poulose <suzuki.poulose@arm.com>,
 sashiko-reviews@lists.linux.dev, kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-12-steven.price@arm.com>
 <sashiko-outbox-249829@kernel.org>
 <6c6904b9-6f33-4ada-a1bb-82c29f84c41d@arm.com>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <6c6904b9-6f33-4ada-a1bb-82c29f84c41d@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 06/12/2026 23:48, Suzuki K Poulose wrote:
> On 04/12/2026 12:44, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 5 potential
>> issues to consider:
>> - [Critical] KVM: arm64: kvm_realm_unmap_stage2_all() omits shared
>>    mappings on mm release
>> - [High] KVM: arm64: realm stage-2 unmap aborts early on RMI_BLOCKED or
>>    undelegate
>> - [Low] KVM: arm64: handle_access_fault() unguarded for VM_REALM stage-2
>>    walk
>> - [Low] KVM: arm64: realm_map_unprotected() retries block map without
>>    RTT destroy
>> - [Low] KVM: arm64: realm unmap allocates RTT levels on RMI_ERROR_RTT
>>    err_level
>> -- 

[... comments already address by Suzuki ...]

>>
>> If it can, kvm_handle_guest_abort() handles
>> esr_fsc_is_access_flag_fault(esr)
>> via handle_access_fault() before dispatching to vm_mem_abort().  Unlike
>> protected pKVM, which guards pkvm_pgtable_stage2_mkyoung() with
>> WARN_ON(kvm_vm_is_protected(...)), is_protected_kvm_enabled() is false
>> for
>> VM_REALM, so handle_access_fault() calls kvm_pgtable_stage2_mkyoung()
>> directly
>> on mmu->pgt, walking the RMM-delegated root RTT pages from the host and
>> triggering a Granule Protection Fault.
> 
> That said, it would be good to add some early exit with WARN_ON.

Ack, I'll add a WARN_ON and exit early as an extra protection to avoid GPFs.

Thanks,
Steve

