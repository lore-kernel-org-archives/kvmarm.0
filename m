Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211187;
	b=ekrVs6kg65LBUrAqBurjNgA5dkgWQIXcJ6ApIbdBIfkKxlzPQWNxMrkePrHZNA/6HcSB
	 MjuipgjzkeVIiOhe2kY340wy/YXxNuKxn1loPf31scPOvhwmYC9U8X1W9iVWHi3UbqFHo
	 ZePuUCE6XOBqljnM8khGSWIGWEpv7cDTr7UC5IklFdH776mJwq8ihmJ41XzsNfS9KqSi1
	 Pv/fZgD6fLlzwv4271VoAJgp5QYwSrnNjS7pgX7DeOYqJd/oU6eB8X+pmDvklcSk4kdOu
	 bTXrqbkchIB/SyyJGVC9GW9Zeo936AJFBwGIkVZfYFMGJYE9WjGX9ceum3H1xXU5IUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211187;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=acqk7hdofjtIuzK+K6r4xJtY+td5A74q3zdcmze/G+4=;
	b=jjg60sS2I8scv0BkMbSTLqt/yPQSVPnfXbYDVKujTLfIHqk6XkZnbuqHvRpHlnJBsihA
	 h5jVOrViB4/5GlaAx6Dk18Ds/C601lAMesLB8+pWpziCj9uEkXxvg2nMuLDC/n+dX/72b
	 3R679LNJbEVfscTP6khk12NCfA+Za0oh0Eo05MGdWBaKIcE6bZbYzw/3Bl/vAuVDcHQeH
	 5k8tpDyInOmA6u+6pWBNZcSZaMckRxG8sMsFC179ViRxFo0Lad00veKC6wjS+VRnxg8CP
	 G3B6IO+CFkZjtBP91mIlkFaH49l/ig1AkxRbaPtpR6mBA0sfk5AfL7hHVyG/AUBnBlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B/FJsJ+g";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4C4606A322;
	Wed,  2 Dec 2026 11:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B/FJsJ+g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 255091F00899;
	Wed,  2 Dec 2026 11:32:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796211186;
	bh=acqk7hdofjtIuzK+K6r4xJtY+td5A74q3zdcmze/G+4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=B/FJsJ+gpH0K0umZk21R0xffjzAf/nmFcfDzy1dWEfGXzjgIgYCALuc5TgHI+0t+b
	 IN7uaUYl5KeY2u3gfIhUmVv5hTuXkjRMWAqgF2YOs2ws9VjfAPi3oO8lOluD9TH5jx
	 /atp2Kw5RXY5uaDrkL0FY3mnZnUpQ7S2Yqw2tRk0s1wCt0PAYiytyIUSzGCTrSKpPd
	 aOmXkZS4pDHnWswrAZCUwq5EckZdJBTSqnoQ1judYEYHO2b38T4xRuKjC6LjCGBKqM
	 s5z8CdJPoB9KU5Dqldqtvgwtn9xBHhsOev4qUIvXSo5PUhLHLymWbX9EKMKgfbqxyn
	 PiRXAYn7AlKmg==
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
In-Reply-To: <9huzse0imhob.fsf@tarunix.c.googlers.com> (tarunsahu@google.com's
	message of "Mon, 30 Nov 2026 16:02:12 +0000")
References: <20261110050202.529473-1-tarunsahu@google.com>
	<20261110050202.529473-6-tarunsahu@google.com>
	<2vxzo6bbwlqv.fsf@kernel.org> <9huzse0imhob.fsf@tarunix.c.googlers.com>
Date: Wed, 02 Dec 2026 11:32:58 +0000
Message-ID: <2vxz7bhrvrx1.fsf@kernel.org>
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

On Mon, Nov 30 2026, tarunsahu@google.com wrote:

> Pratyush Yadav <pratyush@kernel.org> writes:
[...]
>>> +#define KHO_SER_NR_FLAGS(nr_required, nr_optional) \
>>> +	DIV_ROUND_UP((__u32)(nr_required) + (__u32)(nr_optional), 64)
>>
>> That's not number of flags, that the number of bits in the bitmap.
>> Reading KHO_SER_NR_FLAGS() would make me think this is just nr_required
>> + nr_optional.
>
> I could think three name
>
> KHO_SER_FLAGS_SIZE
> KHO_SER_FLAGS_LEN

This one sounds the best to me.

> KHO_SER_FLAGS_WORDS
>
> which one is more clearer?
[...]

-- 
Regards,
Pratyush Yadav
