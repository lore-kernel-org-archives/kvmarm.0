Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144189;
	b=OjNCaPjV3OOSpezTrOKj+fOFPFYZCxX7LosGN2DAhsLZB8oElPrbqod2lrDwosVHsCVK
	 wVIgMqffr0A8QQcgyv2BZASYuCvVR6JqeIM3OQelmyfEMYM+0vC6OsLlfGyZa/CZ3urFG
	 xyzwqhBmpLkWxOv/kqh8Ftsb9VRZLkroSwrQjUn5mLIAfzwdz7Eo/4yimbOag19hutMMS
	 g0VmYmUkGJG9pZLLti1tUo9A5qkL0QgkTgCDe0CU8D3ycLMXoE9gTvoslNfLCtwrJV+8T
	 nnxYVUQc0vm+/zqXZvoKHn0wPgIwVAkRDHHjvdksFtEUNQh5uG/nYB0E3tmOoyCQFNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144189;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=p2iMvUA5Vw5iJK2R2gammA5hcS3LKWHe1Mkiww5Nf7w=;
	b=2BDNdALI0Fp7y/SIBUtOtnQOu4gLpIbi1PTOU78gm41xwJ/LbwNFC7joU6r9AMjbfd3x
	 2my93dVp/69aQGyMdapq55P1HScNmO8ozFzMxuFxCSQk/nFMlgs0F6Eco8Gc2mNIIoSld
	 34ab/dRUrUjVPZqkiIloBQdpKFx1ZhoZC+0aKfCZy/7Q8+qf/6wALRE5MTHMaf5E9PrOo
	 s9IVLtWKaAtnRhZCUBA2hEbO4hVzjcjErDOnyoOgcsqXFK196RW1qyLifrUDlfxcj0AmD
	 /DM8bihiEqeokJrX6mFHnJl5TypAAX2ecCIimwNyJxTxzXHCughdHtN0oBHgq+0EI9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kLxbxEK+;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE8A6606A322;
	Tue,  1 Dec 2026 16:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE8A6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kLxbxEK+
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 92CD11575;
	Tue,  1 Dec 2026 08:56:24 -0800 (PST)
Received: from [10.57.33.131] (unknown [10.57.33.131])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id EC7D43F86F;
	Tue,  1 Dec 2026 08:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144187; bh=3bInKBW5u38Eso0NKj+LH2HeR+0/dBGbvM9d0K4dyWw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=kLxbxEK+wova674dT2yntUiiGl6ulLkOGsPepgS3csRP1BXj2VQ3FTvyj049d7utw
	 XKk5fQfs7B4IYWrQPifg7JXr9qveiCQsN+hGs4nJaTGoJNQigtst2ESUQrsyLjbYEO
	 UjzkZdcNNGBTL1ClG7C0LFpdKzlV2dqtdDpxUxV4=
Message-ID: <eeb72b6c-1f26-4cb4-8ede-cfd0b3145bad@arm.com>
Date: Tue, 1 Dec 2026 16:56:22 +0000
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
Subject: Re: [PATCH v5 05/11] KVM: arm64: CCA: Add basic infrastructure for
 creating a realm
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
References: <20261130142534.219108-1-steven.price@arm.com>
 <20261130142534.219108-6-steven.price@arm.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261130142534.219108-6-steven.price@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 30/11/2026 14:25, Steven Price wrote:
> Introduce the skeleton functions for creating and destroying a realm.
> The requested IPA size is checked against both the KVM and RMM limits.
> 
> The actual work of constructing the realm will be added in future
> patches.
> 
> Signed-off-by: Steven Price <steven.price@arm.com>

Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>


