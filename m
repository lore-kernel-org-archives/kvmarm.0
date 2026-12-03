Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296541;
	b=pJrBw/RJGNow+wi1mv4ox0fgFEigzcfgsjGvBqP2yKHuUdlprdsvNXqtDPjmZie35ZlJ
	 6MmXQpp3qZVkIjUKqOVZ3HnjUAWUcGt4mBd+qCe16ZPbkqzj50QlukxeAXzsxqrvVu9QB
	 zKG2ckGD6UPplD94QcWKHSmxtj8ea9h15cG8RWdmGkvdUyLue0yEccb0WuqIfxMmOqCsu
	 MQsI9tmcJifc+c5aD6QGSXv/uX6yI90zhGrYgTN2F73eRQtUq4KbRzY+GF/maNR4x7Tlw
	 jyTbx7nxCGylkAwYYLrmTKFC9QZhITH0/2wfI+uU7WXg3z+2LYXATYKl2YUt1P7hoAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296541;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=uQOJQDVsAmAQj1jOYhUfnBovhfRhYhEi07GkABlF4qo=;
	b=su54ktE1fqHWDiZdY0q/DcVj22iQ12pfmJMt7o7Z0ifdGjEzoo7hkbcozMj4IT2/iUxN
	 af8ODPd1GEE2dhtjMHVYKx/OXHFDAuCluWIBlJxUNWRo6TuBbbDtrUYHYlyro05QxmBPt
	 6rS4b4NYfzd21czODvx1xDM6R7VZh1JyxCAB1tIOG+k2WnFzYteSPR3Z+s5uc7m6iQD9h
	 OLhnGswlVaEbnqZ4dzsoKByIdTBYWCHdEd4MMBksUbSWCmINfdK1zf/YV/7aV3IgcQDCE
	 MfZTZSbXLr6ZEpHIZQhpA0OlY9Uviuwsj7fu6liX2bZPFXjip7zA7yMqW2VwqoBB+6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iBFb26v6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01767606A334;
	Thu,  3 Dec 2026 11:15:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iBFb26v6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D4B61F00898;
	Thu,  3 Dec 2026 11:15:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796296540;
	bh=uQOJQDVsAmAQj1jOYhUfnBovhfRhYhEi07GkABlF4qo=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=iBFb26v6WBebih0XRybk1FN2/D7IsiH8setvPUwxk3h7NzQzkO57M01m1VzLIjjAd
	 c/EZu8sq+OeFuhIU5g52A9Pw777y/W5FJ7BtaWB8xEoZciGlc+4+cnBgI6mAkoibul
	 jXEHxcyfJeGMor25tf6zYiRSG/HJ5E+m5DW8YUkXBhORds6BpcTD22lkOH4nb+/wxN
	 PVT3GmEw+QRaHff1I2oj0OEk1ITs7vVoOtIuH8eFpHnLzARIk90pdPWziEdZuF8woP
	 g9C0qnLItjASn57zQXNpOCp0CmRiNFl5FGkZomU/BCwXl9drW9Lylh4M/Ns1gmSByO
	 PPpdeSCSB+rfA==
From: Pratyush Yadav <pratyush@kernel.org>
To: tarunsahu@google.com
Cc: Pratyush Yadav <pratyush@kernel.org>,  Pasha Tatashin
 <pasha.tatashin@soleen.com>,  Mike Rapoport <rppt@kernel.org>,
  robin.murphy@arm.com,  maz@kernel.org,  will@kernel.org,  David Matlack
 <dmatlack@google.com>,  Alexander Graf <graf@amazon.com>,
  seanjc@google.com,  jgg@nvidia.com,  loganodell@google.com,
  arnd@arndb.de,  dwmw2@infradead.org,  baolu.lu@linux.intel.com,  Bjorn
 Helgaas <bhelgaas@google.com>,  oupton@kernel.org,  alex@shazbot.org,
  gle.com@google.com,  pbonzini@redhat.com,  Andrew Morton
 <akpm@linux-foundation.org>,  kevin.tian@intel.com,  joro@8bytes.org,
  kvmarm@lists.linux.dev,  linux-pci@vger.kernel.org,
  kexec@lists.infradead.org,  kvm@vger.kernel.org,  iommu@lists.linux.dev,
  linux-arm-kernel@lists.infradead.org,  skhawaja@google.com,
  sagis@google.com,  linux-arch@vger.kernel.org,  linux-mm@kvack.org,
  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 05/19] kho: Add feature header for fine-grained ABI
 compatibility
In-Reply-To: <9huzjylro1lw.fsf@tarunix.c.googlers.com> (tarunsahu@google.com's
	message of "Wed, 02 Dec 2026 20:43:07 +0000")
References: <20261110050202.529473-1-tarunsahu@google.com>
	<20261110050202.529473-6-tarunsahu@google.com>
	<2vxzo6bbwlqv.fsf@kernel.org> <9huzse0imhob.fsf@tarunix.c.googlers.com>
	<2vxz7bhrvrx1.fsf@kernel.org> <9huzjylro1lw.fsf@tarunix.c.googlers.com>
Date: Thu, 03 Dec 2026 11:15:32 +0000
Message-ID: <2vxzqzfyty23.fsf@kernel.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Wed, Dec 02 2026, tarunsahu@google.com wrote:

> Pratyush Yadav <pratyush@kernel.org> writes:
>
>> On Mon, Nov 30 2026, tarunsahu@google.com wrote:
>>
>>> Pratyush Yadav <pratyush@kernel.org> writes:
>> [...]
>>>>> +#define KHO_SER_NR_FLAGS(nr_required, nr_optional) \
>>>>> +	DIV_ROUND_UP((__u32)(nr_required) + (__u32)(nr_optional), 64)
>>>>
>>>> That's not number of flags, that the number of bits in the bitmap.
>>>> Reading KHO_SER_NR_FLAGS() would make me think this is just nr_required
>>>> + nr_optional.
>>>
>>> I could think three name
>>>
>>> KHO_SER_FLAGS_SIZE
>>> KHO_SER_FLAGS_LEN
>>
>> This one sounds the best to me.
>
>
> Just to be sure, your choice is KHO_SER_FLAGS_LEN, right?

Yes.

>
> I will wait for others if there are no objections.
>
> ~Tarun
>>
>>> KHO_SER_FLAGS_WORDS
>>>
>>> which one is more clearer?

-- 
Regards,
Pratyush Yadav
