Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598496;
	b=rEV0AoI6QWCkCxwyoikLOAwUrHRtqelTWGX9TYWx7eWBubBczDUgBE8LUV2DJNHIIZje
	 qUvx8B5ox5zh4Zv+FeEwcc4o8XXyuV5xslyrUfntc1NXTco7HGqSVBYWouylDZf/bHJOh
	 bqBhtUcJyhhMWMfsyeNmZAqFmybbOwkRa5/Qex68TRr0gGBxR2Ly2xq9TIon0f20MG4MK
	 50lDxNB+19bzs31U1L2JxXWhGyyTEsUIRflD6p6D8GEF42kZ+ycOc2k+a+PlEYGYnjgsz
	 Xt+ex5Ow0fPqukCwMoao/LOEFK4CtT7A9KaYEvhenaLXZ7di3+10YBZn6o94QznpIBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598496;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1iYn657FNtfScrpsFEFWpSxeC+Dr9YT7Ha8VGLIWKMA=;
	b=Vz6e1yaIJyfNvQznfklq1O7mAGv+32BpSIqEmJ9VOtKBlFmyjdPDuINTMorGD3zhHcFL
	 vu9wXivqghF97i4joD9cziA1CdsTxBW4gSDcjtE2Mnnc8gSfL5dK7iE7t/cjax4Gx/kZA
	 ENRuHGNM+vs3vb1lnKW9K6ykA7XtiWgZKzRmrn4stc3ftIoZn8QW5alm9tpZ4Qf/16/3O
	 ahng6Tbh3bZNeAlHh9K3ASUiqS5cH8FhpffzcmeIm8YJdnAa4flx+ku9vdoPszuVSwdAS
	 ZcaEv6WBkzZ+YO5Usr6DN+Dz5oBd8T4GwmyU2jtl44sdZBg9YI422cw1lUKwk7mS+0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=cDKQHKki;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A68DF606A321;
	Sun,  6 Dec 2026 23:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A68DF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=cDKQHKki
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 37E9E1477;
	Sun,  6 Dec 2026 15:08:12 -0800 (PST)
Received: from [10.57.33.69] (unknown [10.57.33.69])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 041D83F86F;
	Sun,  6 Dec 2026 15:08:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796598495; bh=NAQ6g6ur7DAqs1ZHc/0GwvLtsDtpT1b4rxbftTuXJ3g=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=cDKQHKkiVPPIEumvbnXrNBJeaEy+Gm+bVgpno1is4DCgv517PRzGCZoluYwtfNx9j
	 YegbTbVKxiR+ggEjZjpU+L4Yk+qZIvN3MiVsiwIQ04S2Lipb4PG377m4s9t9+PbFKN
	 8uMBULmsh3KnjYg9kBXFEAVO6QoFFdGBy2Ub69fA=
Message-ID: <c18b8249-0620-4a42-b887-584d68fce8a0@arm.com>
Date: Sun, 6 Dec 2026 23:08:09 +0000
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
Subject: Re: [PATCH v6 09/11] KVM: arm64: Select protected VM behaviour by VM
 flavour
Content-Language: en-GB
To: Steven Price <steven.price@arm.com>, kvm@vger.kernel.org,
 kvmarm@lists.linux.dev
Cc: Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
 Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>,
 Oliver Upton <oliver.upton@linux.dev>, Zenghui Yu <yuzenghui@huawei.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei
 <alexandru.elisei@arm.com>, Christoffer Dall <christoffer.dall@arm.com>,
 Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev,
 Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
 Gavin Shan <gshan@redhat.com>, Shanker Donthineni <sdonthineni@nvidia.com>,
 Alper Gun <alpergun@google.com>, "Aneesh Kumar K . V"
 <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>,
 Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Kohei Enju <enju.kohei@fujitsu.com>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-10-steven.price@arm.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261204115725.45272-10-steven.price@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 04/12/2026 11:57, Steven Price wrote:
> Use the VM flavour when choosing the stage-2 fault lock, fault memory
> cache, pre-fault policy and ptdump visibility. This prepares these paths
> for Realm VMs, whose stage-2 tables are managed outside the host.
> 
> Move the VM flavour helper outside the nVHE guard so the shared
> fault-lock helpers can use it.
> 
> Signed-off-by: Steven Price <steven.price@arm.com>
> 

Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>


