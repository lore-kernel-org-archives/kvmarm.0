Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847388;
	b=k9wfppdSborUxuRCuATD8utgYjjD4bPek8/LvQTwEcFPbz5MPWJmtriDsuyJwaBZ6LRp
	 fDA7/f8gN5NRMh+jskXVN4dNqe74OFhozYNeZmlBg4Zr8EVubI8UE1pedWekCWj8sdMKD
	 11XfPTAc/bOQi4GreBjPewl2emvF6nqB/nUItNdwEWvS05/+HuT/XYc4SV/Vv9G9xNo7V
	 aB2F5sKBRVINT3YWP50icgj+RbjCbBzUKmD8+WSB5VZkpbQmJR+HPpJpaSM6DVJVLMie8
	 eICn1FCTbUVanQ98Re5COcAQFDEiuasFRgYvCL4Vc1SNwUyxYBG9XI1Bnl8K+/eGRmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847388;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=iYxkI6mSPJ8KelQLg6PCRHsmvFhiITV2euHLMrXakfw=;
	b=cNDR1/2n53q2IJ6I/txWibqQY2dUS6gQvrE5fzNJBDPxTITLBZpRGJ+IOUS8I6Dr7S1Y
	 bwlLiVCchKniLkP3qWPm92ZtJXK1WdacOkoISHX5zUMmFh4SMNSOPw+SgqbhAGZsSuxH5
	 EWZ4Oe3YNAf3gr7IoVn8lFS3bnGVl87J8+QBEsnPeR0VK1NJ5aBcVH/h4j2xXXrYqzRLW
	 2EIs4cW2/qRBEs0kXBAEG7WkUZh0Gg9ao84y0tuBa+SX1iWZyULlEqo8h7WKT2ZB1hGoW
	 IBKduNBOM5hS6za6NnByiH5fu0QHoeWoATBXK1jOvqg2FLBwRZWrl0O2EFQI5A7UQ5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=fsvGwk3M;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5FC57606A31A;
	Mon, 21 Dec 2026 10:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FC57606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=fsvGwk3M
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 278101477;
	Mon, 21 Dec 2026 02:03:04 -0800 (PST)
Received: from [10.57.34.110] (unknown [10.57.34.110])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E91BE3F85F;
	Mon, 21 Dec 2026 02:03:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797847386; bh=BHVTm6+7QWbA8IxFTD9TpeXd5mNQ/IQxMKxF8su9IV8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=fsvGwk3MvcWxKkne6ixwfpPHfveIz3PqDVIN0S1snuc8XZTVDAPDPVGXMWpTIo8NN
	 nx7xWsOIEaEcphfYIrdcHcJ+NMAK5g271MPSZmn3T2cdMZ0tyN+ktT0DUQLk0Kxf+g
	 wFbEbzAkZ0AyvcJtAQ0tELfjisZVa+LCWpxWdQLk=
Message-ID: <73a62a6c-624a-4cac-bad7-2ffc3188798a@arm.com>
Date: Mon, 21 Dec 2026 10:03:03 +0000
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
Subject: Re: [PATCH 1/1] firmware: arm_rmm: Delay RMM activation
Content-Language: en-GB
To: Catalin Marinas <catalin.marinas@arm.com>,
 Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, kvmarm@lists.linux.dev,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 Will Deacon <will@kernel.org>, Gavin Shan <gshan@redhat.com>,
 linux-arm-kernel@lists.infradead.org, linux-coco@lists.linux.dev,
 Steven Price <steven.price@arm.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Sudeep Holla <sudeep.holla@arm.com>, Mark Rutland <mark.rutland@arm.com>
References: <20261203190500.429721-1-suzuki.poulose@arm.com>
 <20261203190500.429721-2-suzuki.poulose@arm.com>
 <sashiko-outbox-248492@kernel.org>
 <b58dd64c-58fa-47e8-b9f5-649b806e890c@arm.com> <ayV4DSrCOVzC3G-n@arm.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <ayV4DSrCOVzC3G-n@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Catlain

On 18/12/2026 18:14, Catalin Marinas wrote:
> (replying to sashiko is annoying because it drops linux-arm-kernel and
> other recipients, then my filters move this into different mailboxes; we
> might as well get sashiko subscribed to linux-arm-kernel since these
> messages are cross-posted to other lists anyway)

Sorry, I missed adding the whole list back while replying.
Yes, it is really annoying when the Cc list gets dropped
and it is not natural, but I will get used to adding the
CC list back.

> 
> On Thu, Dec 03, 2026 at 10:51:14PM +0000, Suzuki K Poulose wrote:
>> On 03/12/2026 19:23, sashiko-bot@kernel.org wrote:
>>>> +/*
>>>> + * rmm_activate - Activate the RMM if it is usable.
>>>> + *
>>>> + * Returns 0 on success. i.e., when the RMM has been activated (or is already
>>>> + * ACTIVE).
>>>> + */
>>>> +int rmm_activate(void)
>>>> +{
>>>> +	int ret;
>>>> +
>>>> +	guard(mutex)(&rmm_mutex);
>>>> +
>>>> +	if (!READ_ONCE(rmm_ready_for_activation))
>>>> +		return -ENXIO;
>>>> +	if (READ_ONCE(arm64_rmi_is_available))
>>>> +		return 0;
>>>> +	if (READ_ONCE(arm64_rmm_active))
>>>> +		return -ENXIO;
>>>> +	ret = rmm_do_activate();
>>>> +	if (ret)
>>>> +		rmm_ready_for_activation = false;
>>>> +	return ret;
>>>> +}
>>>> +EXPORT_SYMBOL_GPL(rmm_activate);
>>>
>>> [Severity: High]
>>> Can rmm_activate() bypass the kexec and kdump guard when an image is
>>> preloaded before RMM activation?
>>
>>   We expect the users, KVM to activate at boot. On arm64,
>> KVM is always builtin. The PCI TSM IDE driver, not sure if that can
>> be built as a module and can be used without KVM. Anyways, I can
>> make this safe by using something like a refcount on RMM activation
>> "blockers"
> 
> Could we instead block kexec and hibernation based on kvm-arm.mode=rmm,
> similar to what we do for pKVM via cpus_are_stuck_in_kernel()? We can
> combine it with the boot-time probe so that we don't block kexec on a
> host without an RMM and save it to a ro-after-init flag. kexec,
> hibernation and rmm_activate() would all check this flag. It is fixed
> before user space starts. Interestingly, TDX goes the other way, it
> requires "nohibernate" on the command line before activating it.

That would work too, the only issue is that the kvm-arm.mode patches
are comin later with the CCA patches, unless Oliver & Marc are happy
to pull it in as separate patch. I could send something in the next
cycle.

> 
> For PCI TSM IDE, I guess we could refuse it without the kvm mode. When
> actually needed without kvm-arm.mode=rmm, we can make sure proper
> tear-down of delegated pages and RMM deactivation is possible. At that
> point we can also reduce the restrictions on kexec.

Ack

> 
> My proposal was deferred activation thinking it's the easiest but the
> actual problem to address was blocking kexec and hibernate simply
> because the firmware advertises the RMM even if no-one was using it.
> 

Agreed

Suzuki

