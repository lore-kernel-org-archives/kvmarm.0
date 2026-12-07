Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651613;
	b=Y/cijMKFyz9t+2c7+ETVfEano6qeEf0WjA9FAnMZORCSLvwmP0TP9eiDWRCw5pesDqMv
	 h71EPxwTMR3kndQ+1u2VfmEFJqsNVRpBN6BdeNgFof+Lu/qAolhORVsdXBIhXSw0POuR9
	 efmXdeiYt0rs7xQDBDIhL5+i6YBcJrS+doq+6ywh4rLXyQR2cVgcof5rElK32hjFBOUg1
	 SKRf1EqJUkcFvAV1dYNjpX5Ct7ofLUNKna006Ngcw7OlDbGDgtkRsIf6q5/X2R6wiNPva
	 xlcTD9XwDpmYcNVBl/J7V+c6lufvd20r2sn2s5D4y8rzD4Ursc2mxCQfY6zANxe92kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651613;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=YQQxrr/NDH8dlh/ofokcN44lIfXzhsV5u74pW9G2lxc=;
	b=R5en74RQYe3+Uq14es6PxDms0etlLA/FdbLJPF4gZWOApIJFGiM39znpkuT0+h+gliyd
	 dLrN89ElZ5Z6nFefLDrqHGy795ifjeZqysA1mqmT3iMHwc+wrQrWvyw0FWvDUIEdJ31Au
	 ZWp7LZ1/hIIUhZIaz4S0k66sEX9SsFAIZuu3RI6qWyydrTG1qZ0UK35Eusa+LwvPyNdh5
	 B+yvIII5f2vpyO54e9HiO0iocarmhRB227Aaj+Jzu1P5GgcfrAjj6Ki3BrdlQolOESc58
	 VieREoU4/no8kLMh9VVz8yvCwJdO/m2XCFOVy7QfoGsVZxOR9FZ6H3avGZW1U7LPMSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=DANsEUUV;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7E03606A693
	for <kvmarm@lists.linux.dev>; Mon,  7 Dec 2026 13:53:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7E03606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=DANsEUUV
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 92737143D;
	Mon,  7 Dec 2026 05:53:22 -0800 (PST)
Received: from LeoBrasDK.cambridge.arm.com (LeoBrasDK.cambridge.arm.com [10.2.212.21])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 027CF3F632;
	Mon,  7 Dec 2026 05:53:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796651605; bh=FFocBWM5knWvPWSZFmnPdmkpQngAJhpDqqMSIb/nkSk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=DANsEUUVmBnYMSOEMj1STKR7NOxvXxQlDRwspRIOdnTEk+9le3XpcOLzy5+qynV5D
	 fGOhjY0gUXShLz3i3JFVOcbc+1igeYYn9QtGXPpLccSqytxEsCstmoChCAvRbGhAQO
	 B4PEe0BUE58+8zYSxvXn58MRteQw/RReE8u48S1E=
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
Date: Mon,  7 Dec 2026 13:53:15 +0000
Message-ID: <axa6Sz9OvlUTQ10m@LeoBrasDK>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <3020e83d-0abb-4138-9d22-41e0a326151b@huawei.com>
References: <20260929103655.85107-1-zhengtian10@huawei.com> <20260929103655.85107-14-zhengtian10@huawei.com> <auioRICO9Frhk-zT@LeoBrasDK> <5a096cca-713a-4449-83dc-c763dc06c085@huawei.com> <au30PSHX_UBIIx_Y@LeoBrasDK> <0a0952f9-30b3-4799-b3fc-fb871a7f40d8@huawei.com> <axGay9W103SJXo7S@LeoBrasDK> <ca41596c-5784-4321-8673-748b83a0204e@huawei.com> <axKzq_4xl-lky4Hc@LeoBrasDK> <3020e83d-0abb-4138-9d22-41e0a326151b@huawei.com>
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

On Mon, Dec 07, 2026 at 10:58:07AM +0800, Tian Zheng wrote:
[...]
> > > > (If the race is about actually freeing the buffer (not draining), we could
> > > > do that in the RELOAD_STAGE2, but I don't think it's needed.)
> > 
> > What I meant by the above is a 4th option, in which we can free the buffers
> > when processing the RELOAD_STAGE2 request, such as:
> > 
> > Reload stage2. If HDBSS was enabled for this vcpu and now is disabled, we
> > free the buffer (and zero the buffer variable). Since every vcpu will be
> > freeing it's own buffer, we don't need locks, as none will be
> > using/draining the buffer when dealing with a request.
> > 
> > Thoughts?
> > 
> > Thanks!
> > Leo
> 
> Good idea, thanks. Freeing the buffer in the RELOAD_STAGE2 handler
> avoids the race and needs no lock. I'll implement this in the next
> version.
> 
> Thanks!
> Tian
> 

Awesome, thanks!
Leo
